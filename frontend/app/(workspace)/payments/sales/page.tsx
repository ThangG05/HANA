"use client";

import { useState } from "react";
import { useApi } from "@/src/lib/use-api";
import { tien } from "@/src/lib/formatters";
import { Loi, TieuDeTrang, Trong } from "@/src/components/ui";
import { layDoanhSoSale } from "@/src/features/payments/api";

function ngayVN() {
  const d = new Date(Date.now() + 7 * 3_600_000);
  return d.toISOString().slice(0, 10);
}

export default function DoanhSoSalePage() {
  const [tuNgay, setTuNgay] = useState(ngayVN);
  const [denNgay, setDenNgay] = useState(ngayVN);
  const ds = useApi(() => layDoanhSoSale({ tuNgay, denNgay }), [tuNgay, denNgay]);
  return <>
    <TieuDeTrang tieuDe="Doanh số thực thu theo sale" phu="Tính theo khoản tiền đã xác nhận trong kỳ, gắn với sale phụ trách từng hạng mục." />
    <div className="toolbar">
      <label>Từ ngày <input className="input" type="date" value={tuNgay} onChange={(e) => setTuNgay(e.target.value)} /></label>
      <label>Đến ngày <input className="input" type="date" value={denNgay} onChange={(e) => setDenNgay(e.target.value)} /></label>
      <button className="btn btn-ghost" onClick={() => void ds.tai()}>Làm mới</button>
    </div>
    <Loi>{ds.loi}</Loi>
    <div className="stats"><div className="stat"><b>{ds.data ? tien(ds.data.tong_thuc_thu) : "…"}</b><span>Thực thu trong kỳ</span></div></div>
    {ds.data && (ds.data.items.length ? <div className="table-wrap"><table><thead><tr><th>Sale phụ trách</th><th className="right">Đã thu</th><th className="right">Đã hoàn</th><th className="right">Thực thu</th></tr></thead><tbody>
      {ds.data.items.map((r) => <tr key={r.sale_phu_trach_id ?? "chua-gan"}><td>{r.ho_ten}</td><td className="right">{tien(r.tong_thu)}</td><td className="right">{tien(r.tong_hoan)}</td><td className="right"><b>{tien(r.thuc_thu)}</b></td></tr>)}
    </tbody></table></div> : <Trong>Chưa có khoản thu được xác nhận trong khoảng ngày này.</Trong>)}
    <p className="muted small">Khoản chưa xác nhận và giá báo chưa tính vào doanh số. Khoản hoàn được trừ tạm vào sale của giao dịch gốc; HANA cần chốt quy tắc hoàn tiền trước khi dùng số này để tính thưởng. Giao dịch cũ chưa gắn sale được hiển thị riêng.</p>
  </>;
}
