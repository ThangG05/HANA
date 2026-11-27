"use client";

import { FormEvent, useState } from "react";
import { useAuth } from "@/src/lib/auth";
import { loiToiThongBao } from "@/src/lib/api-client";
import { ngayGio } from "@/src/lib/formatters";
import { useApi } from "@/src/lib/use-api";
import { Dialog, Loi, Trong, Truong } from "@/src/components/ui";
import type { LichHen } from "../appointments/types";
import { layCaTheoCoHoi } from "../procedures/api";
import { duongXemAnh, layAnh, taiAnh } from "./api";

export function AnhDieuTriDialog({ lich, dong }: { lich: LichHen | null; dong: () => void }) {
  const { user, can } = useAuth();
  const ds = useApi(() => lich ? layAnh(lich.lich_hen_id) : Promise.resolve([]), [lich?.lich_hen_id]);
  const ca = useApi(() => lich && can("ca_thuc_hien", "xem") ? layCaTheoCoHoi(lich.co_hoi_id) : Promise.resolve([]), [lich?.co_hoi_id]);
  const [file, setFile] = useState<File | null>(null);
  const [loai, setLoai] = useState<"anh_truoc" | "anh_sau">("anh_truoc");
  const [caId, setCaId] = useState("");
  const [loi, setLoi] = useState("");
  const [dang, setDang] = useState(false);
  const duocTai = !!lich && can("tai_lieu", "them") && !!user?.vaiTro.includes("le_tan") && ["da_den", "hoan_thanh"].includes(lich.trang_thai);
  const caCuaLich = (ca.data ?? []).filter((c) => c.lich_hen_id === lich?.lich_hen_id);

  async function gui(e: FormEvent) {
    e.preventDefault();
    if (!lich || !file) return;
    if (loai === "anh_sau" && !caId) return setLoi("Chọn ca đã hoàn thành cho ảnh sau điều trị.");
    setDang(true); setLoi("");
    try { await taiAnh(lich.lich_hen_id, file, loai, caId || undefined); setFile(null); await ds.tai(); }
    catch (err) { setLoi(loiToiThongBao(err)); }
    finally { setDang(false); }
  }

  async function xem(id: string) {
    if (!lich) return;
    const tab = window.open("", "_blank");
    try {
      const { url } = await duongXemAnh(lich.lich_hen_id, id);
      if (tab) { tab.opener = null; tab.location.href = url; }
      else window.location.href = url;
    } catch (err) { tab?.close(); setLoi(loiToiThongBao(err)); }
  }

  return <Dialog mo={!!lich} dong={dong} tieuDe="Ảnh trước/sau điều trị">
    <Loi>{loi || ds.loi}</Loi>
    <p className="muted small">Ảnh gắn với lượt đến này. Lễ tân kiểm tra đúng khách và đúng lần điều trị trước khi tải lên.</p>
    {ds.data && (ds.data.length ? <ul className="rows">{ds.data.map((a) => <li key={a.tai_lieu_id}><b>{a.loai_tai_lieu === "anh_truoc" ? "Ảnh trước" : "Ảnh sau"}</b><span className="muted"> · {ngayGio(a.thoi_diem)}</span> <button className="btn btn-ghost btn-sm" onClick={() => void xem(a.tai_lieu_id)}>Xem ảnh</button></li>)}</ul> : <Trong>Chưa có ảnh cho lượt đến này.</Trong>)}
    {duocTai && <form className="form" onSubmit={gui}>
      <Truong nhan="Loại ảnh"><select value={loai} onChange={(e) => setLoai(e.target.value as "anh_truoc" | "anh_sau")}><option value="anh_truoc">Trước điều trị</option><option value="anh_sau">Sau điều trị</option></select></Truong>
      <Truong nhan={loai === "anh_sau" ? "Ca đã hoàn thành *" : "Ca điều trị (nếu đã lập)"}><select required={loai === "anh_sau"} value={caId} onChange={(e) => setCaId(e.target.value)}><option value="">Chọn ca</option>{caCuaLich.filter((c) => loai !== "anh_sau" || c.trang_thai === "hoan_thanh").map((c) => <option key={c.ca_id} value={c.ca_id}>{c.ten_hang_muc ?? "Hạng mục"} · {c.bac_si ?? "Bác sĩ"}</option>)}</select></Truong>
      <Truong nhan="Chọn ảnh JPEG, PNG hoặc WebP (tối đa 10 MB)"><input type="file" accept="image/jpeg,image/png,image/webp" required onChange={(e) => setFile(e.target.files?.[0] ?? null)} /></Truong>
      <div className="form-actions"><button type="submit" className="btn" disabled={dang || !file}>{dang ? "Đang tải…" : "Lưu ảnh vào hồ sơ"}</button></div>
    </form>}
  </Dialog>;
}
