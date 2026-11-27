"use client";

import { useState, type FormEvent } from "react";
import { Dialog, DangTai, Loi, Nhan, TieuDeTrang, Trong, Truong } from "@/src/components/ui";
import { useAuth } from "@/src/lib/auth";
import { loiToiThongBao } from "@/src/lib/api-client";
import { useApi } from "@/src/lib/use-api";
import { layTatCaNguon, suaNguon, taoNguon } from "@/src/features/catalogs/api";
import type { NguonKhach } from "@/src/features/catalogs/types";

type Form = { kenh: string; ten: string; ma: string };
const rong: Form = { kenh: "", ten: "", ma: "" };

export default function NguonKhachPage() {
  const { can } = useAuth();
  const duocSua = can("nguon_khach", "sua");
  const ds = useApi(() => duocSua ? layTatCaNguon() : Promise.resolve([] as NguonKhach[]), [duocSua]);
  const [muc, setMuc] = useState<NguonKhach | null>(null);
  const [mo, setMo] = useState(false);
  const [form, setForm] = useState<Form>(rong);
  const [loi, setLoi] = useState("");
  const [dangLuu, setDangLuu] = useState(false);

  function moForm(d?: NguonKhach) {
    setMuc(d ?? null);
    setForm(d ? { kenh: d.kenh, ten: d.ten_chien_dich ?? "", ma: d.ma_chien_dich ?? "" } : { ...rong });
    setLoi("");
    setMo(true);
  }
  function dat(key: keyof Form, value: string) { setForm((cu) => ({ ...cu, [key]: value })); }

  async function luu(e: FormEvent) {
    e.preventDefault();
    if (dangLuu) return;
    setDangLuu(true);
    setLoi("");
    try {
      const body = { kenh: form.kenh.trim(), tenChienDich: form.ten.trim(), maChienDich: form.ma.trim() };
      if (muc) await suaNguon(muc.nguon_id, body);
      else await taoNguon(body);
      setMo(false);
      await ds.tai();
    } catch (err) { setLoi(loiToiThongBao(err)); }
    finally { setDangLuu(false); }
  }

  async function doiHoatDong(d: NguonKhach) {
    if (!window.confirm(d.dang_hoat_dong ? `Ngừng dùng nguồn “${d.ten_chien_dich || d.kenh}”? Khách và cơ hội cũ vẫn giữ nguồn này.` : `Kích hoạt lại nguồn “${d.ten_chien_dich || d.kenh}”?`)) return;
    setLoi("");
    try { await suaNguon(d.nguon_id, { dangHoatDong: !d.dang_hoat_dong }); await ds.tai(); }
    catch (err) { setLoi(loiToiThongBao(err)); }
  }

  if (!duocSua) return <Trong>Chỉ quản lý có quyền sửa nguồn khách mới vào được trang này.</Trong>;
  return <>
    <TieuDeTrang tieuDe="Nguồn khách" phu="Theo dõi Fanpage, tệp khách cũ và từng chiến dịch. Ngừng dùng không xóa liên kết với khách trước đây.">
      {can("nguon_khach", "them") && <button className="btn" onClick={() => moForm()}>Thêm nguồn</button>}
    </TieuDeTrang>
    <Loi thuLai={() => void ds.tai()}>{loi || ds.loi}</Loi>
    {ds.dangTai && !ds.data && <DangTai />}
    {ds.data && (ds.data.length === 0 ? <Trong>Chưa có nguồn khách nào.</Trong> :
      <div className="table-wrap"><table><thead><tr><th>Kênh</th><th>Chiến dịch / tệp khách</th><th>Mã</th><th>Trạng thái</th><th>Thao tác</th></tr></thead><tbody>
        {ds.data.map((d) => <tr key={d.nguon_id}>
          <td>{d.kenh}</td><td><strong>{d.ten_chien_dich || "—"}</strong></td><td>{d.ma_chien_dich || "—"}</td>
          <td><Nhan ten={d.dang_hoat_dong ? "Đang dùng" : "Ngừng dùng"} tone={d.dang_hoat_dong ? "xanh" : "xam"} /></td>
          <td><button className="btn btn-ghost btn-sm" onClick={() => moForm(d)}>Sửa</button> <button className="btn btn-ghost btn-sm" onClick={() => void doiHoatDong(d)}>{d.dang_hoat_dong ? "Ngừng dùng" : "Kích hoạt"}</button></td>
        </tr>)}
      </tbody></table></div>)}
    <Dialog mo={mo} dong={() => { if (!dangLuu) setMo(false); }} tieuDe={muc ? "Sửa nguồn khách" : "Thêm nguồn khách"}>
      <form onSubmit={(e) => void luu(e)} className="form-grid">
        <Truong nhan="Kênh"><input className="input" required maxLength={80} value={form.kenh} onChange={(e) => dat("kenh", e.target.value)} placeholder="Ví dụ: fanpage" /></Truong>
        <Truong nhan="Tên chiến dịch / tệp"><input className="input" maxLength={200} value={form.ten} onChange={(e) => dat("ten", e.target.value)} placeholder="Ví dụ: Mai Phương Hana" /></Truong>
        <Truong nhan="Mã chiến dịch" ghiChu="Dùng để đối chiếu nguồn về sau; không trùng với mã đã có."><input className="input" maxLength={100} value={form.ma} onChange={(e) => dat("ma", e.target.value)} /></Truong>
        <div className="field-full"><Loi>{loi}</Loi></div>
        <div className="field-full form-actions"><button type="button" className="btn btn-ghost" onClick={() => setMo(false)} disabled={dangLuu}>Đóng</button><button className="btn" disabled={dangLuu}>{dangLuu ? "Đang lưu…" : "Lưu nguồn"}</button></div>
      </form>
    </Dialog>
  </>;
}
