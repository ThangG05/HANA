"use client";

import { useState, type FormEvent } from "react";
import { Dialog, DangTai, Loi, Nhan, TieuDeTrang, Trong, Truong } from "@/src/components/ui";
import { useAuth } from "@/src/lib/auth";
import { loiToiThongBao } from "@/src/lib/api-client";
import { tien } from "@/src/lib/formatters";
import { useApi } from "@/src/lib/use-api";
import { layTatCaDichVu, suaDichVu, taoDichVu, type NhapDichVu } from "@/src/features/catalogs/api";
import type { DichVu } from "@/src/features/catalogs/types";

type Form = { ten: string; nhom: string; moTa: string; giaTu: string; giaDen: string; phut: string };
const rong: Form = { ten: "", nhom: "", moTa: "", giaTu: "", giaDen: "", phut: "" };

function tuDichVu(d?: DichVu): Form {
  return d ? {
    ten: d.ten_dich_vu, nhom: d.nhom_dich_vu, moTa: d.mo_ta ?? "",
    giaTu: d.gia_tham_khao_tu ?? "", giaDen: d.gia_tham_khao_den ?? "",
    phut: d.thoi_luong_du_kien?.toString() ?? "",
  } : { ...rong };
}

export default function DanhMucDichVuPage() {
  const { can } = useAuth();
  const duocSua = can("dich_vu", "sua");
  const duocThem = can("dich_vu", "them");
  const ds = useApi(() => duocSua ? layTatCaDichVu() : Promise.resolve([] as DichVu[]), [duocSua]);
  const [dangSua, setDangSua] = useState<DichVu | null>(null);
  const [mo, setMo] = useState(false);
  const [form, setForm] = useState<Form>(rong);
  const [loi, setLoi] = useState("");
  const [dangLuu, setDangLuu] = useState(false);

  function moForm(d?: DichVu) {
    setDangSua(d ?? null);
    setForm(tuDichVu(d));
    setLoi("");
    setMo(true);
  }

  function dat<K extends keyof Form>(key: K, value: Form[K]) { setForm((cu) => ({ ...cu, [key]: value })); }

  async function luu(e: FormEvent) {
    e.preventDefault();
    if (dangLuu) return;
    const giaTu = form.giaTu === "" ? undefined : Number(form.giaTu);
    const giaDen = form.giaDen === "" ? undefined : Number(form.giaDen);
    const phut = form.phut === "" ? undefined : Number(form.phut);
    if (giaTu !== undefined && giaDen !== undefined && giaTu > giaDen) return setLoi("Giá từ phải nhỏ hơn hoặc bằng giá đến.");
    const body: NhapDichVu = {
      tenDichVu: form.ten.trim(), nhomDichVu: form.nhom.trim(), moTa: form.moTa.trim(),
      giaThamKhaoTu: giaTu, giaThamKhaoDen: giaDen, thoiLuongDuKien: phut,
    };
    setDangLuu(true);
    setLoi("");
    try {
      if (dangSua) await suaDichVu(dangSua.dich_vu_id, body);
      else await taoDichVu(body);
      setMo(false);
      await ds.tai();
    } catch (err) { setLoi(loiToiThongBao(err)); }
    finally { setDangLuu(false); }
  }

  async function doiHoatDong(d: DichVu) {
    if (!window.confirm(d.dang_hoat_dong ? `Ngừng dùng dịch vụ “${d.ten_dich_vu}”? Báo giá và lịch sử cũ vẫn được giữ.` : `Kích hoạt lại dịch vụ “${d.ten_dich_vu}”?`)) return;
    setLoi("");
    try { await suaDichVu(d.dich_vu_id, { dangHoatDong: !d.dang_hoat_dong }); await ds.tai(); }
    catch (err) { setLoi(loiToiThongBao(err)); }
  }

  if (!duocSua) return <Trong>Chỉ quản lý có quyền sửa danh mục dịch vụ mới vào được trang này.</Trong>;
  return <>
    <TieuDeTrang tieuDe="Danh mục dịch vụ" phu="Quản lý dịch vụ dùng khi tư vấn và lập báo giá. Ngừng dùng sẽ không xóa lịch sử cũ.">
      {duocThem && <button className="btn" onClick={() => moForm()}>Thêm dịch vụ</button>}
    </TieuDeTrang>
    <Loi thuLai={() => void ds.tai()}>{loi || ds.loi}</Loi>
    {ds.dangTai && !ds.data && <DangTai />}
    {ds.data && (ds.data.length === 0 ? <Trong>Chưa có dịch vụ nào.</Trong> :
      <div className="table-wrap"><table><thead><tr><th>Dịch vụ</th><th>Nhóm</th><th>Giá tham khảo</th><th>Thời lượng</th><th>Trạng thái</th><th>Thao tác</th></tr></thead><tbody>
        {ds.data.map((d) => <tr key={d.dich_vu_id}>
          <td><strong>{d.ten_dich_vu}</strong>{d.mo_ta && <div className="muted small">{d.mo_ta}</div>}</td>
          <td>{d.nhom_dich_vu}</td>
          <td>{d.gia_tham_khao_tu != null || d.gia_tham_khao_den != null ? `${tien(d.gia_tham_khao_tu)} – ${tien(d.gia_tham_khao_den)}` : "—"}</td>
          <td>{d.thoi_luong_du_kien ? `${d.thoi_luong_du_kien} phút` : "—"}</td>
          <td><Nhan ten={d.dang_hoat_dong ? "Đang dùng" : "Ngừng dùng"} tone={d.dang_hoat_dong ? "xanh" : "xam"} /></td>
          <td><button className="btn btn-ghost btn-sm" onClick={() => moForm(d)}>Sửa</button> <button className="btn btn-ghost btn-sm" onClick={() => void doiHoatDong(d)}>{d.dang_hoat_dong ? "Ngừng dùng" : "Kích hoạt"}</button></td>
        </tr>)}
      </tbody></table></div>)}
    <Dialog mo={mo} dong={() => { if (!dangLuu) setMo(false); }} tieuDe={dangSua ? "Sửa dịch vụ" : "Thêm dịch vụ"}>
      <form onSubmit={(e) => void luu(e)} className="form-grid">
        <Truong nhan="Tên dịch vụ"><input className="input" required maxLength={200} value={form.ten} onChange={(e) => dat("ten", e.target.value)} /></Truong>
        <Truong nhan="Nhóm dịch vụ"><input className="input" required maxLength={100} value={form.nhom} onChange={(e) => dat("nhom", e.target.value)} /></Truong>
        <Truong nhan="Giá tham khảo từ (đ)"><input className="input" type="number" min={0} max={1_000_000_000_000} value={form.giaTu} onChange={(e) => dat("giaTu", e.target.value)} /></Truong>
        <Truong nhan="Giá tham khảo đến (đ)"><input className="input" type="number" min={0} max={1_000_000_000_000} value={form.giaDen} onChange={(e) => dat("giaDen", e.target.value)} /></Truong>
        <Truong nhan="Thời lượng dự kiến (phút)"><input className="input" type="number" min={1} max={1440} value={form.phut} onChange={(e) => dat("phut", e.target.value)} /></Truong>
        <Truong nhan="Mô tả" rong><textarea className="input" maxLength={2000} rows={3} value={form.moTa} onChange={(e) => dat("moTa", e.target.value)} /></Truong>
        <div className="field-full"><Loi>{loi}</Loi></div>
        <div className="field-full form-actions"><button type="button" className="btn btn-ghost" onClick={() => setMo(false)} disabled={dangLuu}>Đóng</button><button className="btn" disabled={dangLuu}>{dangLuu ? "Đang lưu…" : "Lưu dịch vụ"}</button></div>
      </form>
    </Dialog>
  </>;
}
