import { BadRequestException, ConflictException, ForbiddenException, Injectable, NotFoundException, UnprocessableEntityException } from "@nestjs/common";
import { PrismaService } from "../../prisma/prisma.service.js";
import { AuditService } from "../../audit/audit.service.js";
import { ScopeService } from "../../common/scope.service.js";
import type { AuthUser, PhamVi } from "../../common/types/auth-user.js";
import { TaoHoanTienDto, TaoThuTienDto, TruyVanCongNoDto, TruyVanDoanhSoDto } from "./dto/payment.dto.js";
import { tongHopTien } from "./tong-hop.js";

const so = (v: { toString(): string } | number | string): number => Number(v.toString());
const vnd = (n: number) => `${n.toLocaleString("vi-VN")} đ`;
const loi422 = (code: string, message: string) => new UnprocessableEntityException({ statusCode: 422, code, message });

@Injectable()
export class PaymentsService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly scope: ScopeService,
    private readonly audit: AuditService,
  ) {}

  private async coHoiTrongPhamVi(user: AuthUser, pv: PhamVi, coHoiId: string) {
    const co = await this.prisma.co_hoi_dich_vu.findFirst({ where: { AND: [{ co_hoi_id: coHoiId }, await this.scope.coHoi(user, pv)] } });
    if (!co) throw new NotFoundException("Không tìm thấy cơ hội");
    return co;
  }

  /** Báo giá trong phạm vi: ngoài phạm vi thì 404. */
  private async timBaoGia(user: AuthUser, pv: PhamVi, id: string) {
    const bg = await this.prisma.bao_gia.findUnique({ where: { bao_gia_id: id } });
    if (!bg) throw new NotFoundException("Không tìm thấy báo giá");
    await this.coHoiTrongPhamVi(user, pv, bg.co_hoi_id).catch(() => {
      throw new NotFoundException("Không tìm thấy báo giá");
    });
    return bg;
  }

  private async timGiaoDich(user: AuthUser, pv: PhamVi, id: string) {
    const gd = await this.prisma.thanh_toan.findUnique({ where: { thanh_toan_id: id } });
    if (!gd) throw new NotFoundException("Không tìm thấy giao dịch");
    const bg = await this.timBaoGia(user, pv, gd.bao_gia_id).catch(() => {
      throw new NotFoundException("Không tìm thấy giao dịch");
    });
    return { gd, bg };
  }

  // ---------- đọc ----------

  /** Sổ công nợ theo báo giá đã chấp nhận, trong phạm vi quyền thanh toán của nhân viên. */
  async danhSachCongNo(user: AuthUser, pv: PhamVi, q: TruyVanCongNoDto) {
    const tuKhoa = q.q?.trim();
    const coHoiPhamVi = await this.scope.coHoi(user, pv);
    const bgs = await this.prisma.bao_gia.findMany({
      where: {
        trang_thai: "da_chap_nhan",
        co_hoi_dich_vu: { is: {
          AND: [coHoiPhamVi, ...(tuKhoa ? [{ khach_hang: { is: { OR: [
            { ho_ten: { contains: tuKhoa, mode: "insensitive" as const } },
            { so_dien_thoai: { contains: tuKhoa } },
          ] } } }] : [])],
        } },
      },
      select: {
        bao_gia_id: true, co_hoi_id: true, phien_ban: true, ngay_lap: true,
        co_hoi_dich_vu: { select: {
          khach_hang: { select: { khach_hang_id: true, ho_ten: true, so_dien_thoai: true } },
          dich_vu: { select: { ten_dich_vu: true } },
        } },
      },
      orderBy: { ngay_lap: "desc" },
    });
    const tien = await tongHopTien(this.prisma, bgs.map((b) => b.bao_gia_id));
    const conNo = bgs.filter((b) => (tien.get(b.bao_gia_id)?.conLai ?? 0) > 0);
    const batDau = (q.page - 1) * q.pageSize;
    const items = conNo.slice(batDau, batDau + q.pageSize).map((b) => ({
      bao_gia_id: b.bao_gia_id, co_hoi_id: b.co_hoi_id, phien_ban: b.phien_ban, ngay_lap: b.ngay_lap,
      khach_hang: b.co_hoi_dich_vu.khach_hang, dich_vu: b.co_hoi_dich_vu.dich_vu?.ten_dich_vu ?? null,
      tong_bao_gia: tien.get(b.bao_gia_id)!.tong,
      thuc_thu: tien.get(b.bao_gia_id)!.thucThu,
      con_lai: tien.get(b.bao_gia_id)!.conLai,
    }));
    await this.audit.ghi(user.id, "thanh_toan", "danh_sach_cong_no", "xem");
    return { items, total: conNo.length, page: q.page, pageSize: q.pageSize,
      tong_con_no: conNo.reduce((a, b) => a + tien.get(b.bao_gia_id)!.conLai, 0) };
  }

  /** Các khoản chuyển khoản cần thu ngân đối soát thủ công. */
  async danhSachChoXacNhan(user: AuthUser, pv: PhamVi, q: TruyVanCongNoDto) {
    const tuKhoa = q.q?.trim();
    const where = {
      trang_thai: "cho_xac_nhan",
      bao_gia: { is: { co_hoi_dich_vu: { is: {
        AND: [await this.scope.coHoi(user, pv), ...(tuKhoa ? [{ khach_hang: { is: { OR: [
          { ho_ten: { contains: tuKhoa, mode: "insensitive" as const } },
          { so_dien_thoai: { contains: tuKhoa } },
        ] } } }] : [])],
      } } } },
    };
    const [total, rows] = await this.prisma.$transaction([
      this.prisma.thanh_toan.count({ where }),
      this.prisma.thanh_toan.findMany({
        where, orderBy: { thoi_diem: "asc" }, skip: (q.page - 1) * q.pageSize, take: q.pageSize,
        select: {
          thanh_toan_id: true, so_tien: true, thoi_diem: true, ma_giao_dich: true, ben_cung_cap: true,
          bao_gia: { select: { bao_gia_id: true, co_hoi_id: true, co_hoi_dich_vu: { select: {
            khach_hang: { select: { khach_hang_id: true, ho_ten: true, so_dien_thoai: true } },
            dich_vu: { select: { ten_dich_vu: true } },
          } } } },
        },
      }),
    ]);
    await this.audit.ghi(user.id, "thanh_toan", "danh_sach_cho_xac_nhan", "xem");
    return { items: rows.map((r) => ({
      thanh_toan_id: r.thanh_toan_id, so_tien: so(r.so_tien), thoi_diem: r.thoi_diem,
      ma_giao_dich: r.ma_giao_dich, ben_cung_cap: r.ben_cung_cap,
      bao_gia_id: r.bao_gia.bao_gia_id, co_hoi_id: r.bao_gia.co_hoi_id,
      khach_hang: r.bao_gia.co_hoi_dich_vu.khach_hang,
      dich_vu: r.bao_gia.co_hoi_dich_vu.dich_vu?.ten_dich_vu ?? null,
    })), total, page: q.page, pageSize: q.pageSize };
  }

  /** Mọi báo giá của cơ hội có phát sinh tiền (hoặc đang được chấp nhận), kèm giao dịch và số dư. */
  async theoCoHoi(user: AuthUser, pv: PhamVi, coHoiId: string) {
    await this.coHoiTrongPhamVi(user, pv, coHoiId);
    const bgs = await this.prisma.bao_gia.findMany({ where: { co_hoi_id: coHoiId }, orderBy: { phien_ban: "desc" } });
    const ids = bgs.map((b) => b.bao_gia_id);
    const gds = ids.length ? await this.prisma.thanh_toan.findMany({ where: { bao_gia_id: { in: ids } }, orderBy: { thoi_diem: "asc" } }) : [];
    const hangMuc = ids.length ? await this.prisma.chi_tiet_bao_gia.findMany({ where: { bao_gia_id: { in: ids } }, select: { bao_gia_id: true, chi_tiet_bao_gia_id: true, ten_hang_muc_tai_thoi_diem_bao_gia: true } }) : [];
    const tien = await tongHopTien(this.prisma, ids);
    const nv = await this.prisma.nhan_vien.findMany({ where: { nhan_vien_id: { in: [...new Set(gds.flatMap((g) => [g.thu_ngan_id, g.sale_phu_trach_id]).filter((x): x is string => !!x))] } }, select: { nhan_vien_id: true, ho_ten: true } });
    return bgs
      .filter((b) => b.trang_thai === "da_chap_nhan" || gds.some((g) => g.bao_gia_id === b.bao_gia_id))
      .map((b) => {
        const t = tien.get(b.bao_gia_id)!;
        return {
          bao_gia_id: b.bao_gia_id,
          phien_ban: b.phien_ban,
          trang_thai: b.trang_thai,
          tong_bao_gia: t.tong,
          tong_thu: t.thu,
          tong_hoan: t.hoan,
          thuc_thu: t.thucThu,
          con_lai: t.conLai,
          hang_muc: hangMuc.filter((h) => h.bao_gia_id === b.bao_gia_id).map((h) => ({ chi_tiet_bao_gia_id: h.chi_tiet_bao_gia_id, ten: h.ten_hang_muc_tai_thoi_diem_bao_gia })),
          giao_dich: gds.filter((g) => g.bao_gia_id === b.bao_gia_id).map((g) => ({
            thanh_toan_id: g.thanh_toan_id,
            loai_giao_dich: g.loai_giao_dich,
            so_tien: so(g.so_tien),
            phuong_thuc: g.phuong_thuc,
            trang_thai: g.trang_thai,
            thoi_diem: g.thoi_diem,
            ma_giao_dich: g.ma_giao_dich,
            ben_cung_cap: g.ben_cung_cap,
            giao_dich_goc_id: g.giao_dich_goc_id,
            thu_ngan: nv.find((n) => n.nhan_vien_id === g.thu_ngan_id)?.ho_ten ?? null,
            sale_phu_trach_id: g.sale_phu_trach_id,
            sale_phu_trach: nv.find((n) => n.nhan_vien_id === g.sale_phu_trach_id)?.ho_ten ?? null,
            chi_tiet_bao_gia_id: g.chi_tiet_bao_gia_id,
            xac_nhan_luc: g.xac_nhan_luc,
          })),
        };
      });
  }

  // ---------- ghi ----------

  /** Doanh số vận hành = khoản thu xác nhận trong kỳ - hoàn thành công trong kỳ, theo sale gắn trên từng khoản. */
  async doanhSoTheoSale(user: AuthUser, q: TruyVanDoanhSoDto) {
    if (!user.vaiTro.includes("quan_ly")) throw new ForbiddenException("Chỉ quản lý được xem doanh số toàn phòng khám");
    const tu = q.tuNgay ? new Date(`${q.tuNgay}T00:00:00+07:00`) : undefined;
    const den = q.denNgay ? new Date(new Date(`${q.denNgay}T00:00:00+07:00`).getTime() + 86_400_000) : undefined;
    if ((tu && Number.isNaN(tu.getTime())) || (den && Number.isNaN(den.getTime())) || (tu && den && tu >= den)) throw new BadRequestException("Khoảng ngày không hợp lệ");
    const ds = await this.prisma.thanh_toan.findMany({ where: {
      trang_thai: "thanh_cong", xac_nhan_luc: { ...(tu && { gte: tu }), ...(den && { lt: den }) },
    }, select: { sale_phu_trach_id: true, loai_giao_dich: true, so_tien: true } });
    const ids = [...new Set(ds.map((g) => g.sale_phu_trach_id).filter((id): id is string => !!id))];
    const nv = await this.prisma.nhan_vien.findMany({ where: { nhan_vien_id: { in: ids } }, select: { nhan_vien_id: true, ho_ten: true } });
    const theoSale = new Map<string | null, { sale_phu_trach_id: string | null; ho_ten: string; tong_thu: number; tong_hoan: number; thuc_thu: number }>();
    for (const g of ds) {
      const id = g.sale_phu_trach_id;
      const row = theoSale.get(id) ?? { sale_phu_trach_id: id, ho_ten: nv.find((n) => n.nhan_vien_id === id)?.ho_ten ?? "Chưa gắn sale", tong_thu: 0, tong_hoan: 0, thuc_thu: 0 };
      if (g.loai_giao_dich === "hoan_tien") row.tong_hoan += so(g.so_tien);
      else row.tong_thu += so(g.so_tien);
      row.thuc_thu = row.tong_thu - row.tong_hoan;
      theoSale.set(id, row);
    }
    const items = [...theoSale.values()].sort((a, b) => b.thuc_thu - a.thuc_thu);
    return { items, tong_thuc_thu: items.reduce((a, r) => a + r.thuc_thu, 0) };
  }

  private kiemTraMa(dto: { maGiaoDich?: string; benCungCap?: string }) {
    if (dto.maGiaoDich && !dto.benCungCap) throw new BadRequestException("Nhập ngân hàng/đơn vị đi kèm mã giao dịch");
  }

  private async kiemTraSoTienHangMuc(db: Pick<PrismaService, "chi_tiet_bao_gia" | "thanh_toan">, hangMucId: string, soTien: number) {
    const hm = await db.chi_tiet_bao_gia.findUniqueOrThrow({ where: { chi_tiet_bao_gia_id: hangMucId } });
    const giaTri = hm.thanh_tien == null ? hm.so_luong * so(hm.don_gia) - so(hm.giam_gia) : so(hm.thanh_tien);
    const ds = await db.thanh_toan.findMany({ where: { chi_tiet_bao_gia_id: hangMucId, trang_thai: "thanh_cong" }, select: { so_tien: true, loai_giao_dich: true } });
    const daThu = ds.reduce((a, g) => a + (g.loai_giao_dich === "hoan_tien" ? -so(g.so_tien) : so(g.so_tien)), 0);
    if (soTien > giaTri - daThu) throw loi422("THU_VUOT_HANG_MUC", `Khoản thu vượt số còn lại của hạng mục (${vnd(Math.max(giaTri - daThu, 0))}).`);
  }

  async thu(user: AuthUser, pv: PhamVi, dto: TaoThuTienDto) {
    if (!user.vaiTro.some((v) => ["le_tan", "thu_ngan", "quan_ly"].includes(v))) throw new ForbiddenException("Chỉ lễ tân, thu ngân hoặc quản lý được ghi nhận tiền");
    this.kiemTraMa(dto);
    if (dto.choXacNhan && dto.phuongThuc !== "chuyen_khoan") throw new BadRequestException("Chỉ chuyển khoản mới ghi ở trạng thái chờ xác nhận");
    await this.timBaoGia(user, pv, dto.baoGiaId);
    return this.prisma.$transaction(async (tx) => {
      await tx.$queryRaw`SELECT bao_gia_id FROM public.bao_gia WHERE bao_gia_id = ${dto.baoGiaId}::uuid FOR UPDATE`;
      const bg = await tx.bao_gia.findUniqueOrThrow({ where: { bao_gia_id: dto.baoGiaId } });
      if (bg.trang_thai !== "da_chap_nhan") throw loi422("BAO_GIA_CHUA_CHAP_NHAN", "Chỉ thu tiền trên báo giá đã được khách chấp nhận.");
      const sale = await tx.nhan_vien.findFirst({ where: { nhan_vien_id: dto.salePhuTrachId, trang_thai_tai_khoan: "hoat_dong" }, select: { nhan_vien_id: true } });
      const vaiTroSale = await tx.vai_tro.findUnique({ where: { ma_vai_tro: "tu_van" }, select: { vai_tro_id: true } });
      const ganVaiTro = vaiTroSale ? await tx.nhan_vien_vai_tro.findFirst({ where: { nhan_vien_id: dto.salePhuTrachId, vai_tro_id: vaiTroSale.vai_tro_id }, select: { nhan_vien_id: true } }) : null;
      if (!sale || !ganVaiTro) throw new BadRequestException("Sale phụ trách không tồn tại hoặc không còn hoạt động");
      const hangMuc = await tx.chi_tiet_bao_gia.findMany({ where: { bao_gia_id: bg.bao_gia_id }, select: { chi_tiet_bao_gia_id: true } });
      const hangMucId = dto.chiTietBaoGiaId ?? (hangMuc.length === 1 ? hangMuc[0].chi_tiet_bao_gia_id : null);
      if (!hangMucId || !hangMuc.some((h) => h.chi_tiet_bao_gia_id === hangMucId)) throw new BadRequestException("Chọn hạng mục dịch vụ thuộc báo giá cho khoản thu");
      await this.kiemTraSoTienHangMuc(tx, hangMucId, dto.soTien);
      const t = (await tongHopTien(tx, [bg.bao_gia_id])).get(bg.bao_gia_id)!;
      if (dto.soTien > t.conLai) throw loi422("THU_VUOT_BAO_GIA", `Số tiền vượt phần còn lại của báo giá (${vnd(Math.max(t.conLai, 0))}).`);
      const gd = await tx.thanh_toan.create({ data: {
        bao_gia_id: bg.bao_gia_id, loai_giao_dich: dto.loai, so_tien: dto.soTien,
        phuong_thuc: dto.phuongThuc, trang_thai: dto.choXacNhan ? "cho_xac_nhan" : "thanh_cong",
        ma_giao_dich: dto.maGiaoDich ?? null, ben_cung_cap: dto.benCungCap ?? null,
        sale_phu_trach_id: sale.nhan_vien_id, chi_tiet_bao_gia_id: hangMucId,
        xac_nhan_luc: dto.choXacNhan ? null : new Date(),
        thu_ngan_id: user.id, nguoi_tao_id: user.id,
      } });
      await this.audit.ghi(user.id, "thanh_toan", gd.thanh_toan_id, "them", tx);
      return this.moTa(gd);
    });
  }

  async hoan(user: AuthUser, pv: PhamVi, dto: TaoHoanTienDto) {
    if (!user.vaiTro.includes("quan_ly")) throw new ForbiddenException("Chỉ quản lý được duyệt hoàn tiền");
    this.kiemTraMa(dto);
    const { gd: banDau } = await this.timGiaoDich(user, pv, dto.giaoDichGocId);
    return this.prisma.$transaction(async (tx) => {
      await tx.$queryRaw`SELECT bao_gia_id FROM public.bao_gia WHERE bao_gia_id = ${banDau.bao_gia_id}::uuid FOR UPDATE`;
      const goc = await tx.thanh_toan.findUniqueOrThrow({ where: { thanh_toan_id: dto.giaoDichGocId } });
      if (goc.loai_giao_dich === "hoan_tien" || goc.trang_thai !== "thanh_cong") throw loi422("GOC_KHONG_HOP_LE", "Chỉ hoàn tiền cho khoản thu đã thành công.");
      const daHoan = (await tx.thanh_toan.findMany({ where: { giao_dich_goc_id: goc.thanh_toan_id, trang_thai: "thanh_cong" } })).reduce((a, g) => a + so(g.so_tien), 0);
      const conHoan = so(goc.so_tien) - daHoan;
      if (dto.soTien > conHoan) throw loi422("HOAN_VUOT_KHOAN_THU", `Số tiền hoàn vượt phần còn có thể hoàn của khoản thu này (${vnd(conHoan)}).`);
      const gd = await tx.thanh_toan.create({ data: {
        bao_gia_id: goc.bao_gia_id, loai_giao_dich: "hoan_tien", giao_dich_goc_id: goc.thanh_toan_id,
        so_tien: dto.soTien, phuong_thuc: dto.phuongThuc, trang_thai: "thanh_cong",
        ma_giao_dich: dto.maGiaoDich ?? null, ben_cung_cap: dto.benCungCap ?? null,
        sale_phu_trach_id: goc.sale_phu_trach_id, chi_tiet_bao_gia_id: goc.chi_tiet_bao_gia_id, xac_nhan_luc: new Date(),
        thu_ngan_id: user.id, nguoi_tao_id: user.id,
      } });
      await this.audit.ghi(user.id, "thanh_toan", gd.thanh_toan_id, "them", tx);
      return this.moTa(gd);
    });
  }

  /** Chuyển khoản chờ xác nhận → thành công (tiền đã về) hoặc → hủy/thất bại. */
  async capNhatChoXacNhan(user: AuthUser, pv: PhamVi, id: string, den: "thanh_cong" | "that_bai" | "huy") {
    if (!user.vaiTro.some((v) => ["le_tan", "thu_ngan", "quan_ly"].includes(v))) throw new ForbiddenException("Chỉ lễ tân, thu ngân hoặc quản lý được xác nhận khoản thu");
    const { gd: banDau } = await this.timGiaoDich(user, pv, id);
    return this.prisma.$transaction(async (tx) => {
      await tx.$queryRaw`SELECT bao_gia_id FROM public.bao_gia WHERE bao_gia_id = ${banDau.bao_gia_id}::uuid FOR UPDATE`;
      const gd = await tx.thanh_toan.findUniqueOrThrow({ where: { thanh_toan_id: id } });
      if (gd.trang_thai !== "cho_xac_nhan") throw loi422("TRANG_THAI_KHONG_HOP_LE", "Chỉ xử lý được giao dịch đang chờ xác nhận.");
      if (den === "thanh_cong") {
        const bg = await tx.bao_gia.findUniqueOrThrow({ where: { bao_gia_id: gd.bao_gia_id } });
        if (bg.trang_thai !== "da_chap_nhan") throw loi422("BAO_GIA_CHUA_CHAP_NHAN", "Báo giá không còn ở trạng thái đã chấp nhận, không xác nhận thu được.");
        const t = (await tongHopTien(tx, [bg.bao_gia_id])).get(bg.bao_gia_id)!;
        if (so(gd.so_tien) > t.conLai) throw loi422("THU_VUOT_BAO_GIA", `Số tiền vượt phần còn lại của báo giá (${vnd(Math.max(t.conLai, 0))}).`);
        if (gd.chi_tiet_bao_gia_id) await this.kiemTraSoTienHangMuc(tx, gd.chi_tiet_bao_gia_id, so(gd.so_tien));
      }
      const kq = await tx.thanh_toan.updateMany({ where: { thanh_toan_id: id, trang_thai: "cho_xac_nhan" }, data: { trang_thai: den, ...(den === "thanh_cong" && { xac_nhan_luc: new Date(), thu_ngan_id: user.id }) } });
      if (kq.count !== 1) throw new ConflictException("Giao dịch vừa được người khác xử lý, hãy tải lại");
      await this.audit.ghi(user.id, "thanh_toan", id, "sua", tx);
      return this.moTa(await tx.thanh_toan.findUniqueOrThrow({ where: { thanh_toan_id: id } }));
    });
  }

  private moTa(g: { thanh_toan_id: string; bao_gia_id: string; loai_giao_dich: string; so_tien: { toString(): string }; phuong_thuc: string; trang_thai: string; thoi_diem: Date; sale_phu_trach_id: string | null; chi_tiet_bao_gia_id: string | null; xac_nhan_luc: Date | null }) {
    return { thanh_toan_id: g.thanh_toan_id, bao_gia_id: g.bao_gia_id, loai_giao_dich: g.loai_giao_dich, so_tien: so(g.so_tien), phuong_thuc: g.phuong_thuc, trang_thai: g.trang_thai, thoi_diem: g.thoi_diem, sale_phu_trach_id: g.sale_phu_trach_id, chi_tiet_bao_gia_id: g.chi_tiet_bao_gia_id, xac_nhan_luc: g.xac_nhan_luc };
  }
}
