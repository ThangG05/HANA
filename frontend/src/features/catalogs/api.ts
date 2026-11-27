import { api } from "@/src/lib/api-client";
import type { CoSo, DichVu, NguonKhach, NhanVien } from "./types";

export const layDichVu = () => api<DichVu[]>("/services");
export const layTatCaDichVu = () => api<DichVu[]>("/services", { query: { includeInactive: true } });
export type NhapDichVu = { tenDichVu: string; nhomDichVu: string; moTa?: string; giaThamKhaoTu?: number; giaThamKhaoDen?: number; thoiLuongDuKien?: number };
export const taoDichVu = (b: NhapDichVu) => api<DichVu>("/services", { method: "POST", body: b });
export const suaDichVu = (id: string, b: Partial<NhapDichVu> & { dangHoatDong?: boolean }) => api<DichVu>(`/services/${id}`, { method: "PATCH", body: b });
export const layNguon = () => api<NguonKhach[]>("/sources");
export const layTatCaNguon = () => api<NguonKhach[]>("/sources", { query: { includeInactive: true } });
export type NhapNguon = { kenh: string; tenChienDich?: string; maChienDich?: string };
export const taoNguon = (b: NhapNguon) => api<NguonKhach>("/sources", { method: "POST", body: b });
export const suaNguon = (id: string, b: Partial<NhapNguon> & { dangHoatDong?: boolean }) => api<NguonKhach>(`/sources/${id}`, { method: "PATCH", body: b });
export const layCoSo = () => api<CoSo[]>("/facilities");
export const layNhanVien = (role?: string) => api<NhanVien[]>("/staff", { query: { role } });
