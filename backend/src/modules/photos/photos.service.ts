import { BadRequestException, ForbiddenException, Injectable, NotFoundException, ServiceUnavailableException } from "@nestjs/common";
import { ConfigService } from "@nestjs/config";
import { createClient } from "@supabase/supabase-js";
import { randomUUID } from "node:crypto";
import { PrismaService } from "../../prisma/prisma.service.js";
import { ScopeService } from "../../common/scope.service.js";
import { AuditService } from "../../audit/audit.service.js";
import type { AuthUser, PhamVi } from "../../common/types/auth-user.js";
import { TaiAnhDto } from "./dto/photo.dto.js";

type AnhTaiLen = { buffer: Buffer; mimetype: string; size: number };

@Injectable()
export class PhotosService {
  constructor(private readonly prisma: PrismaService, private readonly scope: ScopeService, private readonly audit: AuditService, private readonly config: ConfigService) {}

  private async storage() {
    const key = this.config.get<string>("SUPABASE_SERVICE_ROLE_KEY");
    if (!key) throw new ServiceUnavailableException("Chưa cấu hình kho ảnh riêng tư trên backend");
    const client = createClient(this.config.getOrThrow<string>("SUPABASE_URL"), key, { auth: { persistSession: false } });
    const bucket = this.config.get<string>("HANA_PRIVATE_BUCKET") || "hana-private-clinical";
    const current = await client.storage.getBucket(bucket);
    if (current.error) {
      const created = await client.storage.createBucket(bucket, { public: false, fileSizeLimit: 10 * 1024 * 1024, allowedMimeTypes: ["image/jpeg", "image/png", "image/webp"] });
      if (created.error) throw new ServiceUnavailableException("Không tạo được kho ảnh riêng tư");
    } else if (current.data.public) throw new ServiceUnavailableException("Kho ảnh đang mở công khai, cần chuyển về riêng tư");
    return client.storage.from(bucket);
  }

  private async lichTrongPhamVi(user: AuthUser, pv: PhamVi, id: string) {
    const lich = await this.prisma.lich_hen.findFirst({ where: { AND: [{ lich_hen_id: id }, await this.scope.lichHen(user, pv)] } });
    if (!lich) throw new NotFoundException("Không tìm thấy lượt hẹn trong phạm vi quyền");
    return lich;
  }

  async danhSach(user: AuthUser, pv: PhamVi, id: string) {
    await this.lichTrongPhamVi(user, pv, id);
    const ds = await this.prisma.tai_lieu.findMany({ where: { lich_hen_id: id, loai_tai_lieu: { in: ["anh_truoc", "anh_sau"] } }, orderBy: { thoi_diem: "asc" }, select: { tai_lieu_id: true, loai_tai_lieu: true, ca_id: true, thoi_diem: true, nguoi_tai_id: true } });
    await this.audit.ghi(user.id, "tai_lieu", id, "xem");
    return ds;
  }

  async taiAnh(user: AuthUser, pv: PhamVi, id: string, dto: TaiAnhDto, file?: AnhTaiLen) {
    if (!user.vaiTro.includes("le_tan")) throw new ForbiddenException("Lễ tân phụ trách tiếp nhận ảnh điều trị");
    const lich = await this.lichTrongPhamVi(user, pv, id);
    if (!["da_den", "hoan_thanh"].includes(lich.trang_thai)) throw new BadRequestException("Chỉ nhập ảnh sau khi khách đã đến phòng khám");
    if (!file?.buffer || file.size < 1 || file.size > 10 * 1024 * 1024) throw new BadRequestException("Ảnh phải có dung lượng từ 1 byte đến 10 MB");
    const loaiMime = file.mimetype;
    const dungDinhDang = loaiMime === "image/jpeg" ? file.buffer[0] === 0xff && file.buffer[1] === 0xd8 :
      loaiMime === "image/png" ? file.buffer.subarray(0, 8).equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10])) :
      loaiMime === "image/webp" ? file.buffer.toString("ascii", 0, 4) === "RIFF" && file.buffer.toString("ascii", 8, 12) === "WEBP" : false;
    if (!dungDinhDang) throw new BadRequestException("Chỉ nhận ảnh JPEG, PNG hoặc WebP hợp lệ");
    if (dto.loai === "anh_sau" && !dto.caId) throw new BadRequestException("Ảnh sau điều trị cần chọn ca đã hoàn thành");
    if (dto.caId) {
      const ca = await this.prisma.ca_thuc_hien.findFirst({ where: { ca_id: dto.caId, lich_hen_id: id, co_hoi_id: lich.co_hoi_id, khach_hang_id: lich.khach_hang_id }, select: { ca_id: true, trang_thai: true } });
      if (!ca) throw new BadRequestException("Ca điều trị không thuộc lượt khách này");
      if (dto.loai === "anh_sau" && ca.trang_thai !== "hoan_thanh") throw new BadRequestException("Chỉ tải ảnh sau khi ca đã hoàn thành");
    }
    const duoi = loaiMime === "image/jpeg" ? "jpg" : loaiMime === "image/png" ? "png" : "webp";
    const path = `${lich.khach_hang_id}/${id}/${randomUUID()}.${duoi}`;
    const storage = await this.storage();
    const { error } = await storage.upload(path, file.buffer, { contentType: loaiMime, upsert: false });
    if (error) throw new ServiceUnavailableException("Không lưu được ảnh vào kho riêng tư");
    try {
      const row = await this.prisma.tai_lieu.create({ data: {
        khach_hang_id: lich.khach_hang_id, lich_hen_id: id, ca_id: dto.caId ?? null,
        loai_tai_lieu: dto.loai, vi_tri_luu_rieng_tu: path, nguoi_tai_id: user.id,
        muc_bao_mat: "y_khoa", muc_dich_su_dung: "ho_so_dieu_tri", nguoi_tao_id: user.id,
      } });
      await this.audit.ghi(user.id, "tai_lieu", row.tai_lieu_id, "them");
      return { tai_lieu_id: row.tai_lieu_id, loai_tai_lieu: row.loai_tai_lieu, ca_id: row.ca_id, thoi_diem: row.thoi_diem };
    } catch (e) { await storage.remove([path]); throw e; }
  }

  async duongXem(user: AuthUser, pv: PhamVi, id: string, photoId: string) {
    await this.lichTrongPhamVi(user, pv, id);
    const row = await this.prisma.tai_lieu.findFirst({ where: { tai_lieu_id: photoId, lich_hen_id: id, loai_tai_lieu: { in: ["anh_truoc", "anh_sau"] } } });
    if (!row) throw new NotFoundException("Không tìm thấy ảnh");
    const { data, error } = await (await this.storage()).createSignedUrl(row.vi_tri_luu_rieng_tu, 60);
    if (error || !data?.signedUrl) throw new ServiceUnavailableException("Không tạo được đường xem ảnh");
    await this.audit.ghi(user.id, "tai_lieu", photoId, "xem");
    return { url: data.signedUrl, het_han_sau_giay: 60 };
  }
}
