-- HANA decisions 2026-11: manager approval, sale attribution, doctor notification, visit photos.
-- Apply once after 000/001 on a fresh project, or once on the existing project after backup.
BEGIN;

ALTER TABLE public.bao_gia
  ADD COLUMN nguoi_duyet_id uuid REFERENCES public.nhan_vien(nhan_vien_id) ON DELETE RESTRICT,
  ADD COLUMN duyet_luc timestamptz;

ALTER TABLE public.thanh_toan
  ADD COLUMN sale_phu_trach_id uuid REFERENCES public.nhan_vien(nhan_vien_id) ON DELETE RESTRICT,
  ADD COLUMN chi_tiet_bao_gia_id uuid,
  ADD COLUMN xac_nhan_luc timestamptz,
  ADD CONSTRAINT thanh_toan_hang_muc_bao_gia_fk
    FOREIGN KEY (chi_tiet_bao_gia_id, bao_gia_id)
    REFERENCES public.chi_tiet_bao_gia(chi_tiet_bao_gia_id, bao_gia_id);
UPDATE public.thanh_toan SET xac_nhan_luc = thoi_diem
  WHERE trang_thai = 'thanh_cong' AND xac_nhan_luc IS NULL;
CREATE INDEX thanh_toan_sale_xac_nhan_idx ON public.thanh_toan(sale_phu_trach_id, xac_nhan_luc)
  WHERE trang_thai = 'thanh_cong';

ALTER TABLE public.lich_hen
  ADD COLUMN bao_bac_si_luc timestamptz,
  ADD COLUMN nguoi_bao_id uuid REFERENCES public.nhan_vien(nhan_vien_id) ON DELETE RESTRICT,
  ADD COLUMN roi_co_so_luc timestamptz;

ALTER TABLE public.ca_thuc_hien
  ADD COLUMN lich_hen_id uuid,
  ADD CONSTRAINT ca_thuc_hien_lich_hen_fk
    FOREIGN KEY (lich_hen_id, co_hoi_id, khach_hang_id)
    REFERENCES public.lich_hen(lich_hen_id, co_hoi_id, khach_hang_id);
CREATE INDEX ca_thuc_hien_lich_hen_idx ON public.ca_thuc_hien(lich_hen_id);

-- The document FK also verifies that the appointment belongs to the same customer.
ALTER TABLE public.lich_hen
  ADD CONSTRAINT lich_hen_id_khach_hang_id_key UNIQUE (lich_hen_id, khach_hang_id);

ALTER TABLE public.tai_lieu
  ADD COLUMN lich_hen_id uuid,
  ADD CONSTRAINT tai_lieu_lich_hen_fk
    FOREIGN KEY (lich_hen_id, khach_hang_id)
    REFERENCES public.lich_hen(lich_hen_id, khach_hang_id);
CREATE INDEX tai_lieu_lich_hen_idx ON public.tai_lieu(lich_hen_id);

INSERT INTO public.co_so(ten_co_so, dia_chi, mui_gio)
SELECT 'HANA Premium', '276 Cao Thắng, Quận 10, TP.HCM', 'Asia/Ho_Chi_Minh'
WHERE NOT EXISTS (SELECT 1 FROM public.co_so);

INSERT INTO public.nguon_khach(kenh, ten_chien_dich, ma_chien_dich)
SELECT 'fanpage', 'Mai Phương Hana', 'mai-phuong-hana'
WHERE NOT EXISTS (SELECT 1 FROM public.nguon_khach WHERE ma_chien_dich = 'mai-phuong-hana' OR (kenh = 'fanpage' AND ten_chien_dich = 'Mai Phương Hana'));
INSERT INTO public.nguon_khach(kenh, ten_chien_dich, ma_chien_dich)
SELECT 'khach_cu', 'Tệp chăm sóc khách hàng cũ', 'tep-khach-cu'
WHERE NOT EXISTS (SELECT 1 FROM public.nguon_khach WHERE ma_chien_dich = 'tep-khach-cu' OR (kenh = 'khach_cu' AND ten_chien_dich = 'Tệp chăm sóc khách hàng cũ'));

-- Reception records payments and uploads photos for a checked-in visit.
INSERT INTO public.quyen_vai_tro(vai_tro_id, doi_tuong, hanh_dong, pham_vi)
SELECT v.vai_tro_id, p.doi_tuong, p.hanh_dong, 'co_so'
FROM public.vai_tro v
CROSS JOIN (VALUES
  ('bao_gia', 'xem'), ('ca_thuc_hien', 'xem'), ('thanh_toan', 'xem'), ('thanh_toan', 'them'),
  ('thanh_toan', 'sua'), ('tai_lieu', 'xem'), ('tai_lieu', 'them')
) AS p(doi_tuong, hanh_dong)
WHERE v.ma_vai_tro = 'le_tan'
ON CONFLICT DO NOTHING;

INSERT INTO public.quyen_vai_tro(vai_tro_id, doi_tuong, hanh_dong, pham_vi)
SELECT v.vai_tro_id, 'tai_lieu', 'xem', 'duoc_giao'
FROM public.vai_tro v WHERE v.ma_vai_tro = 'bac_si'
ON CONFLICT DO NOTHING;

INSERT INTO public.quyen_vai_tro(vai_tro_id, doi_tuong, hanh_dong, pham_vi)
SELECT v.vai_tro_id, 'tai_lieu', 'xem', 'toan_bo'
FROM public.vai_tro v WHERE v.ma_vai_tro = 'quan_ly'
ON CONFLICT DO NOTHING;

COMMIT;
