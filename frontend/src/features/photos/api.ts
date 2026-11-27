import { api } from "@/src/lib/api-client";

export interface AnhDieuTri {
  tai_lieu_id: string;
  loai_tai_lieu: "anh_truoc" | "anh_sau";
  ca_id: string | null;
  thoi_diem: string;
  nguoi_tai_id?: string;
}

export const layAnh = (lichId: string) => api<AnhDieuTri[]>(`/appointments/${lichId}/photos`);
export const duongXemAnh = (lichId: string, anhId: string) => api<{ url: string; het_han_sau_giay: number }>(`/appointments/${lichId}/photos/${anhId}/url`);
export function taiAnh(lichId: string, file: File, loai: "anh_truoc" | "anh_sau", caId?: string) {
  const body = new FormData();
  body.append("file", file);
  body.append("loai", loai);
  if (caId) body.append("caId", caId);
  return api<AnhDieuTri>(`/appointments/${lichId}/photos`, { method: "POST", body });
}
