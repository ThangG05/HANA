CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE public.bao_gia (
  bao_gia_id uuid NOT NULL DEFAULT gen_random_uuid(),
  co_hoi_id uuid NOT NULL,
  tham_kham_id uuid NOT NULL,
  phien_ban integer NOT NULL DEFAULT 1,
  ngay_lap timestamp with time zone NOT NULL DEFAULT now(),
  hieu_luc_den timestamp with time zone,
  trang_thai text NOT NULL DEFAULT 'nhap'::text,
  nguoi_lap_id uuid,
  khach_xac_nhan_luc timestamp with time zone,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid,
  nguoi_duyet_id uuid,
  duyet_luc timestamp with time zone
);

CREATE TABLE public.ca_thuc_hien (
  ca_id uuid NOT NULL DEFAULT gen_random_uuid(),
  khach_hang_id uuid NOT NULL,
  co_hoi_id uuid NOT NULL,
  tham_kham_id uuid NOT NULL,
  bao_gia_id uuid NOT NULL,
  chi_tiet_bao_gia_id uuid NOT NULL,
  bac_si_id uuid NOT NULL,
  co_so_id uuid NOT NULL,
  du_kien_luc timestamp with time zone,
  bat_dau_luc timestamp with time zone,
  ket_thuc_luc timestamp with time zone,
  trang_thai text NOT NULL DEFAULT 'du_kien'::text,
  kiem_tra_truoc_ca text,
  ky_thuat_thuc_hien text,
  huong_dan_sau_ca text,
  nguoi_ban_giao_id uuid,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid,
  lich_hen_id uuid
);

CREATE TABLE public.canh_bao_y_khoa (
  canh_bao_id uuid NOT NULL DEFAULT gen_random_uuid(),
  ca_id uuid NOT NULL,
  thoi_diem_bao timestamp with time zone NOT NULL DEFAULT now(),
  mo_ta text NOT NULL,
  muc_uu_tien text NOT NULL DEFAULT 'cao'::text,
  bac_si_nhan_id uuid,
  thoi_diem_tiep_nhan timestamp with time zone,
  huong_xu_ly text,
  trang_thai text NOT NULL DEFAULT 'moi'::text,
  thoi_diem_dong timestamp with time zone,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.cham_soc_sau_ca (
  cham_soc_id uuid NOT NULL DEFAULT gen_random_uuid(),
  ca_id uuid NOT NULL,
  moc_id uuid,
  han_thuc_hien timestamp with time zone NOT NULL,
  nguoi_phu_trach_id uuid,
  trang_thai text NOT NULL DEFAULT 'cho_thuc_hien'::text,
  thoi_diem_thuc_te timestamp with time zone,
  phan_hoi text,
  huong_xu_ly text,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.chi_tiet_bao_gia (
  chi_tiet_bao_gia_id uuid NOT NULL DEFAULT gen_random_uuid(),
  bao_gia_id uuid NOT NULL,
  dich_vu_id uuid NOT NULL,
  ten_hang_muc_tai_thoi_diem_bao_gia text NOT NULL,
  so_luong integer NOT NULL DEFAULT 1,
  don_gia numeric NOT NULL,
  giam_gia numeric NOT NULL DEFAULT 0,
  thanh_tien numeric,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.co_hoi_dich_vu (
  co_hoi_id uuid NOT NULL DEFAULT gen_random_uuid(),
  khach_hang_id uuid NOT NULL,
  dich_vu_id uuid NOT NULL,
  nguon_id uuid,
  tu_van_vien_id uuid,
  mong_muon text,
  ngan_sach_tu numeric,
  ngan_sach_den numeric,
  thoi_diem_du_kien date,
  trang_thai text NOT NULL DEFAULT 'moi'::text,
  ly_do_chua_chot text,
  ngay_tiep_nhan timestamp with time zone NOT NULL DEFAULT now(),
  ngay_chot timestamp with time zone,
  ngay_dong timestamp with time zone,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.co_so (
  co_so_id uuid NOT NULL DEFAULT gen_random_uuid(),
  ten_co_so text NOT NULL,
  dia_chi text,
  so_dien_thoai text,
  mui_gio text NOT NULL DEFAULT 'Asia/Ho_Chi_Minh'::text,
  gio_hoat_dong jsonb NOT NULL DEFAULT '{}'::jsonb,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.cong_viec (
  cong_viec_id uuid NOT NULL DEFAULT gen_random_uuid(),
  khach_hang_id uuid NOT NULL,
  co_hoi_id uuid,
  lich_hen_id uuid,
  loai_cong_viec text NOT NULL,
  noi_dung text NOT NULL,
  nguoi_phu_trach_id uuid,
  han_hoan_thanh timestamp with time zone NOT NULL,
  muc_uu_tien text NOT NULL DEFAULT 'binh_thuong'::text,
  trang_thai text NOT NULL DEFAULT 'cho_lam'::text,
  hoan_thanh_luc timestamp with time zone,
  ket_qua text,
  khoa_chong_trung text,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.danh_gia (
  danh_gia_id uuid NOT NULL DEFAULT gen_random_uuid(),
  khach_hang_id uuid NOT NULL,
  ca_id uuid,
  ngay_khao_sat date NOT NULL DEFAULT ((now() AT TIME ZONE 'Asia/Ho_Chi_Minh'::text))::date,
  diem integer NOT NULL,
  thang_diem integer NOT NULL DEFAULT 5,
  nhan_xet text,
  nguoi_xu_ly_id uuid,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.dich_vu (
  dich_vu_id uuid NOT NULL DEFAULT gen_random_uuid(),
  ten_dich_vu text NOT NULL,
  nhom_dich_vu text NOT NULL,
  mo_ta text,
  gia_tham_khao_tu numeric,
  gia_tham_khao_den numeric,
  thoi_luong_du_kien integer,
  dang_hoat_dong boolean NOT NULL DEFAULT true,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.dong_y (
  dong_y_id uuid NOT NULL DEFAULT gen_random_uuid(),
  khach_hang_id uuid NOT NULL,
  ca_id uuid,
  muc_dich text NOT NULL,
  trang_thai text NOT NULL DEFAULT 'dong_y'::text,
  phien_ban_noi_dung text NOT NULL,
  thoi_diem_dong_y timestamp with time zone NOT NULL DEFAULT now(),
  thoi_diem_rut_lai timestamp with time zone,
  bang_chung text NOT NULL,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.giao_dich_sepay (
  sepay_id text NOT NULL,
  so_tien numeric NOT NULL,
  noi_dung text,
  ma_tham_chieu text,
  ngan_hang text,
  so_tai_khoan text,
  thoi_diem_ngan_hang timestamp with time zone,
  ket_qua text NOT NULL,
  ly_do text,
  thanh_toan_id uuid,
  ghi_chu_xu_ly text,
  nguoi_xu_ly_id uuid,
  xu_ly_luc timestamp with time zone,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now()
);

CREATE TABLE public.khach_hang (
  khach_hang_id uuid NOT NULL DEFAULT gen_random_uuid(),
  ho_ten text NOT NULL,
  ngay_sinh date,
  so_dien_thoai text,
  so_dien_thoai_chuan text,
  email text,
  zalo_id text,
  khu_vuc text,
  kenh_lien_he_uu_tien text,
  khung_gio_lien_he text,
  nguon_dau_tien_id uuid,
  nhan_vien_phu_trach_id uuid,
  khach_gioi_thieu_id uuid,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.ky_thanh_toan (
  ky_id uuid NOT NULL DEFAULT gen_random_uuid(),
  bao_gia_id uuid NOT NULL,
  so_ky integer NOT NULL,
  ngay_den_han date NOT NULL,
  so_tien_phai_tra numeric NOT NULL,
  ben_thu_tien text NOT NULL DEFAULT 'hana'::text,
  doi_tac text,
  ma_hop_dong_doi_tac text,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.lan_tham_kham (
  tham_kham_id uuid NOT NULL DEFAULT gen_random_uuid(),
  khach_hang_id uuid NOT NULL,
  co_hoi_id uuid NOT NULL,
  lich_hen_id uuid,
  bac_si_id uuid NOT NULL,
  thoi_diem_kham timestamp with time zone NOT NULL DEFAULT now(),
  tien_su text,
  di_ung text,
  ket_qua_tham_kham text,
  phuong_an_de_xuat text,
  ket_luan_dieu_kien text,
  ma_ho_so_y_khoa_ngoai text,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.lich_hen (
  lich_hen_id uuid NOT NULL DEFAULT gen_random_uuid(),
  khach_hang_id uuid NOT NULL,
  co_hoi_id uuid NOT NULL,
  co_so_id uuid NOT NULL,
  bac_si_id uuid,
  phong text,
  loai_lich_hen text NOT NULL DEFAULT 'kham'::text,
  bat_dau timestamp with time zone NOT NULL,
  ket_thuc timestamp with time zone NOT NULL,
  trang_thai text NOT NULL DEFAULT 'cho_xac_nhan'::text,
  thoi_diem_den timestamp with time zone,
  ly_do_huy text,
  lich_hen_truoc_id uuid,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid,
  bao_bac_si_luc timestamp with time zone,
  nguoi_bao_id uuid,
  roi_co_so_luc timestamp with time zone
);

CREATE TABLE public.lich_su_trang_thai (
  lich_su_id uuid NOT NULL DEFAULT gen_random_uuid(),
  co_hoi_id uuid NOT NULL,
  trang_thai_cu text,
  trang_thai_moi text NOT NULL,
  thoi_diem timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_thay_doi_id uuid,
  ly_do text
);

CREATE TABLE public.mau_cham_soc (
  mau_id uuid NOT NULL DEFAULT gen_random_uuid(),
  dich_vu_id uuid NOT NULL,
  phien_ban integer NOT NULL DEFAULT 1,
  nguoi_duyet_id uuid,
  ngay_duyet timestamp with time zone,
  trang_thai text NOT NULL DEFAULT 'nhap'::text,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.moc_cham_soc (
  moc_id uuid NOT NULL DEFAULT gen_random_uuid(),
  mau_id uuid NOT NULL,
  khoang_thoi_gian_sau_ca integer NOT NULL,
  don_vi text NOT NULL DEFAULT 'ngay'::text,
  noi_dung text NOT NULL,
  loai_lien_he text NOT NULL,
  vai_tro_phu_trach uuid,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.nguon_khach (
  nguon_id uuid NOT NULL DEFAULT gen_random_uuid(),
  kenh text NOT NULL,
  ten_chien_dich text,
  ma_chien_dich text,
  dang_hoat_dong boolean NOT NULL DEFAULT true,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.nhan_vien (
  nhan_vien_id uuid NOT NULL DEFAULT gen_random_uuid(),
  auth_user_id uuid,
  ho_ten text NOT NULL,
  bo_phan text,
  chuc_danh text,
  co_so_id uuid,
  trang_thai_tai_khoan text NOT NULL DEFAULT 'hoat_dong'::text,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.nhan_vien_vai_tro (
  nhan_vien_id uuid NOT NULL,
  vai_tro_id uuid NOT NULL,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.nhat_ky_truy_cap (
  nhat_ky_id uuid NOT NULL DEFAULT gen_random_uuid(),
  nguoi_dung_id uuid,
  doi_tuong text NOT NULL,
  ma_ban_ghi text NOT NULL,
  hanh_dong text NOT NULL,
  thoi_diem timestamp with time zone NOT NULL DEFAULT now()
);

CREATE TABLE public.phan_bo_thanh_toan (
  thanh_toan_id uuid NOT NULL,
  ky_id uuid NOT NULL,
  bao_gia_id uuid NOT NULL,
  so_tien_phan_bo numeric NOT NULL,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.quyen_vai_tro (
  vai_tro_id uuid NOT NULL,
  doi_tuong text NOT NULL,
  hanh_dong text NOT NULL,
  pham_vi text NOT NULL,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.tai_lieu (
  tai_lieu_id uuid NOT NULL DEFAULT gen_random_uuid(),
  khach_hang_id uuid NOT NULL,
  ca_id uuid,
  loai_tai_lieu text NOT NULL,
  vi_tri_luu_rieng_tu text NOT NULL,
  nguoi_tai_id uuid,
  thoi_diem timestamp with time zone NOT NULL DEFAULT now(),
  muc_bao_mat text NOT NULL DEFAULT 'han_che'::text,
  muc_dich_su_dung text NOT NULL,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid,
  lich_hen_id uuid
);

CREATE TABLE public.thanh_toan (
  thanh_toan_id uuid NOT NULL DEFAULT gen_random_uuid(),
  bao_gia_id uuid NOT NULL,
  loai_giao_dich text NOT NULL,
  so_tien numeric NOT NULL,
  phuong_thuc text NOT NULL,
  trang_thai text NOT NULL DEFAULT 'cho_xac_nhan'::text,
  thoi_diem timestamp with time zone NOT NULL DEFAULT now(),
  ma_giao_dich text,
  ben_cung_cap text,
  thu_ngan_id uuid,
  giao_dich_goc_id uuid,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid,
  ma_doi_soat text,
  sale_phu_trach_id uuid,
  chi_tiet_bao_gia_id uuid,
  xac_nhan_luc timestamp with time zone
);

CREATE TABLE public.tuong_tac (
  tuong_tac_id uuid NOT NULL DEFAULT gen_random_uuid(),
  khach_hang_id uuid NOT NULL,
  co_hoi_id uuid,
  nhan_vien_id uuid,
  kenh text NOT NULL,
  chieu text NOT NULL,
  thoi_diem timestamp with time zone NOT NULL DEFAULT now(),
  thoi_luong_giay integer,
  noi_dung_tom_tat text,
  ket_qua text,
  la_tu_dong boolean NOT NULL DEFAULT false,
  he_thong_nguon text,
  ma_su_kien_ngoai text,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

CREATE TABLE public.v_tong_hop_bao_gia (
  bao_gia_id uuid,
  co_hoi_id uuid,
  phien_ban integer,
  trang_thai text,
  tong_bao_gia numeric,
  tong_thu numeric,
  tong_hoan numeric,
  thuc_thu numeric
);

CREATE TABLE public.vai_tro (
  vai_tro_id uuid NOT NULL DEFAULT gen_random_uuid(),
  ma_vai_tro text NOT NULL,
  ten_vai_tro text NOT NULL,
  ngay_tao timestamp with time zone NOT NULL DEFAULT now(),
  ngay_cap_nhat timestamp with time zone NOT NULL DEFAULT now(),
  nguoi_tao_id uuid
);

ALTER TABLE khach_hang ADD CONSTRAINT khach_hang_check CHECK ((khach_gioi_thieu_id IS DISTINCT FROM khach_hang_id));
ALTER TABLE khach_hang ADD CONSTRAINT khach_hang_check1 CHECK ((COALESCE(NULLIF(btrim(so_dien_thoai), ''::text), NULLIF(btrim(email), ''::text), NULLIF(btrim(zalo_id), ''::text)) IS NOT NULL));
ALTER TABLE khach_hang ADD CONSTRAINT khach_hang_pkey PRIMARY KEY (khach_hang_id);
ALTER TABLE khach_hang ADD CONSTRAINT khach_hang_nguon_dau_tien_id_fkey FOREIGN KEY (nguon_dau_tien_id) REFERENCES nguon_khach(nguon_id) ON DELETE RESTRICT;
ALTER TABLE khach_hang ADD CONSTRAINT khach_hang_nhan_vien_phu_trach_id_fkey FOREIGN KEY (nhan_vien_phu_trach_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE co_so ADD CONSTRAINT co_so_ten_co_so_check CHECK ((btrim(ten_co_so) <> ''::text));
ALTER TABLE co_so ADD CONSTRAINT co_so_gio_hoat_dong_check CHECK ((jsonb_typeof(gio_hoat_dong) = 'object'::text));
ALTER TABLE co_so ADD CONSTRAINT co_so_pkey PRIMARY KEY (co_so_id);
ALTER TABLE nhan_vien ADD CONSTRAINT nhan_vien_ho_ten_check CHECK ((btrim(ho_ten) <> ''::text));
ALTER TABLE nhan_vien ADD CONSTRAINT nhan_vien_trang_thai_tai_khoan_check CHECK ((trang_thai_tai_khoan = ANY (ARRAY['hoat_dong'::text, 'khoa'::text])));
ALTER TABLE nhan_vien ADD CONSTRAINT nhan_vien_pkey PRIMARY KEY (nhan_vien_id);
ALTER TABLE nhan_vien ADD CONSTRAINT nhan_vien_auth_user_id_key UNIQUE (auth_user_id);
ALTER TABLE nhan_vien ADD CONSTRAINT nhan_vien_auth_user_id_fkey FOREIGN KEY (auth_user_id) REFERENCES auth.users(id) ON DELETE SET NULL;
ALTER TABLE nhan_vien ADD CONSTRAINT nhan_vien_co_so_id_fkey FOREIGN KEY (co_so_id) REFERENCES co_so(co_so_id) ON DELETE RESTRICT;
ALTER TABLE nhan_vien ADD CONSTRAINT nhan_vien_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE vai_tro ADD CONSTRAINT vai_tro_pkey PRIMARY KEY (vai_tro_id);
ALTER TABLE vai_tro ADD CONSTRAINT vai_tro_ma_vai_tro_key UNIQUE (ma_vai_tro);
ALTER TABLE vai_tro ADD CONSTRAINT vai_tro_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE nhan_vien_vai_tro ADD CONSTRAINT nhan_vien_vai_tro_pkey PRIMARY KEY (nhan_vien_id, vai_tro_id);
ALTER TABLE nhan_vien_vai_tro ADD CONSTRAINT nhan_vien_vai_tro_nhan_vien_id_fkey FOREIGN KEY (nhan_vien_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE nhan_vien_vai_tro ADD CONSTRAINT nhan_vien_vai_tro_vai_tro_id_fkey FOREIGN KEY (vai_tro_id) REFERENCES vai_tro(vai_tro_id) ON DELETE RESTRICT;
ALTER TABLE nhan_vien_vai_tro ADD CONSTRAINT nhan_vien_vai_tro_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE khach_hang ADD CONSTRAINT khach_hang_khach_gioi_thieu_id_fkey FOREIGN KEY (khach_gioi_thieu_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE khach_hang ADD CONSTRAINT khach_hang_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_bac_si_id_fkey FOREIGN KEY (bac_si_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_co_hoi_id_khach_hang_id_fkey FOREIGN KEY (co_hoi_id, khach_hang_id) REFERENCES co_hoi_dich_vu(co_hoi_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE quyen_vai_tro ADD CONSTRAINT quyen_vai_tro_hanh_dong_check CHECK ((hanh_dong = ANY (ARRAY['xem'::text, 'them'::text, 'sua'::text, 'xoa'::text, 'xuat'::text, 'duyet'::text])));
ALTER TABLE quyen_vai_tro ADD CONSTRAINT quyen_vai_tro_pham_vi_check CHECK ((pham_vi = ANY (ARRAY['duoc_giao'::text, 'co_so'::text, 'toan_bo'::text])));
ALTER TABLE quyen_vai_tro ADD CONSTRAINT quyen_vai_tro_pkey PRIMARY KEY (vai_tro_id, doi_tuong, hanh_dong, pham_vi);
ALTER TABLE quyen_vai_tro ADD CONSTRAINT quyen_vai_tro_vai_tro_id_fkey FOREIGN KEY (vai_tro_id) REFERENCES vai_tro(vai_tro_id) ON DELETE RESTRICT;
ALTER TABLE quyen_vai_tro ADD CONSTRAINT quyen_vai_tro_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE dich_vu ADD CONSTRAINT dich_vu_ten_dich_vu_check CHECK ((btrim(ten_dich_vu) <> ''::text));
ALTER TABLE dich_vu ADD CONSTRAINT dich_vu_gia_tham_khao_tu_check CHECK ((gia_tham_khao_tu >= (0)::numeric));
ALTER TABLE dich_vu ADD CONSTRAINT dich_vu_gia_tham_khao_den_check CHECK ((gia_tham_khao_den >= (0)::numeric));
ALTER TABLE dich_vu ADD CONSTRAINT dich_vu_thoi_luong_du_kien_check CHECK ((thoi_luong_du_kien > 0));
ALTER TABLE dich_vu ADD CONSTRAINT dich_vu_check CHECK ((gia_tham_khao_tu <= gia_tham_khao_den));
ALTER TABLE dich_vu ADD CONSTRAINT dich_vu_pkey PRIMARY KEY (dich_vu_id);
ALTER TABLE dich_vu ADD CONSTRAINT dich_vu_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE nguon_khach ADD CONSTRAINT nguon_khach_pkey PRIMARY KEY (nguon_id);
ALTER TABLE nguon_khach ADD CONSTRAINT nguon_khach_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE khach_hang ADD CONSTRAINT khach_hang_ho_ten_check CHECK ((btrim(ho_ten) <> ''::text));
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_ngan_sach_tu_check CHECK ((ngan_sach_tu >= (0)::numeric));
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_ngan_sach_den_check CHECK ((ngan_sach_den >= (0)::numeric));
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['moi'::text, 'dang_tu_van'::text, 'da_hen'::text, 'da_kham'::text, 'da_chot'::text, 'dang_hau_phau'::text, 'hoan_tat'::text, 'can_nuoi_duong'::text, 'ngung_cham_soc'::text])));
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_check CHECK ((ngan_sach_tu <= ngan_sach_den));
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_check1 CHECK ((ngay_chot >= ngay_tiep_nhan));
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_check2 CHECK ((ngay_dong >= ngay_tiep_nhan));
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_pkey PRIMARY KEY (co_hoi_id);
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_co_hoi_id_khach_hang_id_key UNIQUE (co_hoi_id, khach_hang_id);
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_khach_hang_id_fkey FOREIGN KEY (khach_hang_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_dich_vu_id_fkey FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(dich_vu_id) ON DELETE RESTRICT;
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_nguon_id_fkey FOREIGN KEY (nguon_id) REFERENCES nguon_khach(nguon_id) ON DELETE RESTRICT;
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_tu_van_vien_id_fkey FOREIGN KEY (tu_van_vien_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE co_hoi_dich_vu ADD CONSTRAINT co_hoi_dich_vu_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE lich_su_trang_thai ADD CONSTRAINT lich_su_trang_thai_trang_thai_cu_check CHECK ((trang_thai_cu = ANY (ARRAY['moi'::text, 'dang_tu_van'::text, 'da_hen'::text, 'da_kham'::text, 'da_chot'::text, 'dang_hau_phau'::text, 'hoan_tat'::text, 'can_nuoi_duong'::text, 'ngung_cham_soc'::text])));
ALTER TABLE lich_su_trang_thai ADD CONSTRAINT lich_su_trang_thai_trang_thai_moi_check CHECK ((trang_thai_moi = ANY (ARRAY['moi'::text, 'dang_tu_van'::text, 'da_hen'::text, 'da_kham'::text, 'da_chot'::text, 'dang_hau_phau'::text, 'hoan_tat'::text, 'can_nuoi_duong'::text, 'ngung_cham_soc'::text])));
ALTER TABLE lich_su_trang_thai ADD CONSTRAINT lich_su_trang_thai_pkey PRIMARY KEY (lich_su_id);
ALTER TABLE lich_su_trang_thai ADD CONSTRAINT lich_su_trang_thai_co_hoi_id_fkey FOREIGN KEY (co_hoi_id) REFERENCES co_hoi_dich_vu(co_hoi_id) ON DELETE RESTRICT;
ALTER TABLE lich_su_trang_thai ADD CONSTRAINT lich_su_trang_thai_nguoi_thay_doi_id_fkey FOREIGN KEY (nguoi_thay_doi_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_co_so_id_fkey FOREIGN KEY (co_so_id) REFERENCES co_so(co_so_id) ON DELETE RESTRICT;
ALTER TABLE chi_tiet_bao_gia ADD CONSTRAINT chi_tiet_bao_gia_pkey PRIMARY KEY (chi_tiet_bao_gia_id);
ALTER TABLE tuong_tac ADD CONSTRAINT tuong_tac_chieu_check CHECK ((chieu = ANY (ARRAY['den'::text, 'di'::text])));
ALTER TABLE tuong_tac ADD CONSTRAINT tuong_tac_thoi_luong_giay_check CHECK ((thoi_luong_giay >= 0));
ALTER TABLE tuong_tac ADD CONSTRAINT tuong_tac_check CHECK (((ma_su_kien_ngoai IS NULL) OR (he_thong_nguon IS NOT NULL)));
ALTER TABLE tuong_tac ADD CONSTRAINT tuong_tac_pkey PRIMARY KEY (tuong_tac_id);
ALTER TABLE tuong_tac ADD CONSTRAINT tuong_tac_he_thong_nguon_ma_su_kien_ngoai_key UNIQUE (he_thong_nguon, ma_su_kien_ngoai);
ALTER TABLE tuong_tac ADD CONSTRAINT tuong_tac_khach_hang_id_fkey FOREIGN KEY (khach_hang_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE tuong_tac ADD CONSTRAINT tuong_tac_nhan_vien_id_fkey FOREIGN KEY (nhan_vien_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE tuong_tac ADD CONSTRAINT tuong_tac_co_hoi_id_khach_hang_id_fkey FOREIGN KEY (co_hoi_id, khach_hang_id) REFERENCES co_hoi_dich_vu(co_hoi_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE tuong_tac ADD CONSTRAINT tuong_tac_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_loai_lich_hen_check CHECK ((loai_lich_hen = ANY (ARRAY['kham'::text, 'thuc_hien'::text, 'tai_kham'::text])));
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['cho_xac_nhan'::text, 'da_xac_nhan'::text, 'da_den'::text, 'hoan_thanh'::text, 'huy'::text, 'khong_den'::text, 'da_doi_lich'::text])));
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_check CHECK ((ket_thuc > bat_dau));
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_check1 CHECK ((lich_hen_truoc_id IS DISTINCT FROM lich_hen_id));
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_pkey PRIMARY KEY (lich_hen_id);
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_lich_hen_id_co_hoi_id_khach_hang_id_key UNIQUE (lich_hen_id, co_hoi_id, khach_hang_id);
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_khach_hang_id_fkey FOREIGN KEY (khach_hang_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_lich_hen_truoc_id_co_hoi_id_khach_hang_id_fkey FOREIGN KEY (lich_hen_truoc_id, co_hoi_id, khach_hang_id) REFERENCES lich_hen(lich_hen_id, co_hoi_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_muc_uu_tien_check CHECK ((muc_uu_tien = ANY (ARRAY['thap'::text, 'binh_thuong'::text, 'cao'::text, 'khan_cap'::text])));
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['cho_lam'::text, 'dang_lam'::text, 'hoan_thanh'::text, 'huy'::text])));
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_check CHECK (((lich_hen_id IS NULL) OR (co_hoi_id IS NOT NULL)));
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_check1 CHECK (((trang_thai <> 'hoan_thanh'::text) OR (hoan_thanh_luc IS NOT NULL)));
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_pkey PRIMARY KEY (cong_viec_id);
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_khoa_chong_trung_key UNIQUE (khoa_chong_trung);
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_khach_hang_id_fkey FOREIGN KEY (khach_hang_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_nguoi_phu_trach_id_fkey FOREIGN KEY (nguoi_phu_trach_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_co_hoi_id_khach_hang_id_fkey FOREIGN KEY (co_hoi_id, khach_hang_id) REFERENCES co_hoi_dich_vu(co_hoi_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_lich_hen_id_co_hoi_id_khach_hang_id_fkey FOREIGN KEY (lich_hen_id, co_hoi_id, khach_hang_id) REFERENCES lich_hen(lich_hen_id, co_hoi_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE cong_viec ADD CONSTRAINT cong_viec_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE lan_tham_kham ADD CONSTRAINT lan_tham_kham_pkey PRIMARY KEY (tham_kham_id);
ALTER TABLE lan_tham_kham ADD CONSTRAINT lan_tham_kham_tham_kham_id_co_hoi_id_key UNIQUE (tham_kham_id, co_hoi_id);
ALTER TABLE lan_tham_kham ADD CONSTRAINT lan_tham_kham_khach_hang_id_fkey FOREIGN KEY (khach_hang_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE lan_tham_kham ADD CONSTRAINT lan_tham_kham_bac_si_id_fkey FOREIGN KEY (bac_si_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE lan_tham_kham ADD CONSTRAINT lan_tham_kham_co_hoi_id_khach_hang_id_fkey FOREIGN KEY (co_hoi_id, khach_hang_id) REFERENCES co_hoi_dich_vu(co_hoi_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE lan_tham_kham ADD CONSTRAINT lan_tham_kham_lich_hen_id_co_hoi_id_khach_hang_id_fkey FOREIGN KEY (lich_hen_id, co_hoi_id, khach_hang_id) REFERENCES lich_hen(lich_hen_id, co_hoi_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE lan_tham_kham ADD CONSTRAINT lan_tham_kham_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE chi_tiet_bao_gia ADD CONSTRAINT chi_tiet_bao_gia_chi_tiet_bao_gia_id_bao_gia_id_key UNIQUE (chi_tiet_bao_gia_id, bao_gia_id);
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_phien_ban_check CHECK ((phien_ban > 0));
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['nhap'::text, 'da_gui'::text, 'da_chap_nhan'::text, 'het_han'::text, 'da_thay_the'::text, 'huy'::text])));
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_check CHECK ((hieu_luc_den >= ngay_lap));
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_check1 CHECK (((trang_thai <> 'da_chap_nhan'::text) OR (khach_xac_nhan_luc IS NOT NULL)));
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_pkey PRIMARY KEY (bao_gia_id);
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_co_hoi_id_phien_ban_key UNIQUE (co_hoi_id, phien_ban);
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_bao_gia_id_co_hoi_id_key UNIQUE (bao_gia_id, co_hoi_id);
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_co_hoi_id_fkey FOREIGN KEY (co_hoi_id) REFERENCES co_hoi_dich_vu(co_hoi_id) ON DELETE RESTRICT;
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_nguoi_lap_id_fkey FOREIGN KEY (nguoi_lap_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_tham_kham_id_co_hoi_id_fkey FOREIGN KEY (tham_kham_id, co_hoi_id) REFERENCES lan_tham_kham(tham_kham_id, co_hoi_id) ON DELETE RESTRICT;
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE chi_tiet_bao_gia ADD CONSTRAINT chi_tiet_bao_gia_so_luong_check CHECK ((so_luong > 0));
ALTER TABLE chi_tiet_bao_gia ADD CONSTRAINT chi_tiet_bao_gia_don_gia_check CHECK ((don_gia >= (0)::numeric));
ALTER TABLE chi_tiet_bao_gia ADD CONSTRAINT chi_tiet_bao_gia_giam_gia_check CHECK ((giam_gia >= (0)::numeric));
ALTER TABLE chi_tiet_bao_gia ADD CONSTRAINT chi_tiet_bao_gia_check CHECK ((giam_gia <= ((so_luong)::numeric * don_gia)));
ALTER TABLE chi_tiet_bao_gia ADD CONSTRAINT chi_tiet_bao_gia_bao_gia_id_fkey FOREIGN KEY (bao_gia_id) REFERENCES bao_gia(bao_gia_id) ON DELETE RESTRICT;
ALTER TABLE chi_tiet_bao_gia ADD CONSTRAINT chi_tiet_bao_gia_dich_vu_id_fkey FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(dich_vu_id) ON DELETE RESTRICT;
ALTER TABLE chi_tiet_bao_gia ADD CONSTRAINT chi_tiet_bao_gia_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_loai_giao_dich_check CHECK ((loai_giao_dich = ANY (ARRAY['dat_coc'::text, 'thanh_toan'::text, 'hoan_tien'::text])));
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_so_tien_check CHECK ((so_tien > (0)::numeric));
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_phuong_thuc_check CHECK ((phuong_thuc = ANY (ARRAY['tien_mat'::text, 'chuyen_khoan'::text, 'the'::text, 'doi_tac'::text])));
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['cho_xac_nhan'::text, 'thanh_cong'::text, 'that_bai'::text, 'huy'::text])));
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_check CHECK ((giao_dich_goc_id IS DISTINCT FROM thanh_toan_id));
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_check1 CHECK (((loai_giao_dich = 'hoan_tien'::text) = (giao_dich_goc_id IS NOT NULL)));
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_check2 CHECK (((ma_giao_dich IS NULL) OR (ben_cung_cap IS NOT NULL)));
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_pkey PRIMARY KEY (thanh_toan_id);
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_ben_cung_cap_ma_giao_dich_key UNIQUE (ben_cung_cap, ma_giao_dich);
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_thanh_toan_id_bao_gia_id_key UNIQUE (thanh_toan_id, bao_gia_id);
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_bao_gia_id_fkey FOREIGN KEY (bao_gia_id) REFERENCES bao_gia(bao_gia_id) ON DELETE RESTRICT;
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_thu_ngan_id_fkey FOREIGN KEY (thu_ngan_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_giao_dich_goc_id_bao_gia_id_fkey FOREIGN KEY (giao_dich_goc_id, bao_gia_id) REFERENCES thanh_toan(thanh_toan_id, bao_gia_id) ON DELETE RESTRICT;
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE ky_thanh_toan ADD CONSTRAINT ky_thanh_toan_so_ky_check CHECK ((so_ky > 0));
ALTER TABLE ky_thanh_toan ADD CONSTRAINT ky_thanh_toan_so_tien_phai_tra_check CHECK ((so_tien_phai_tra >= (0)::numeric));
ALTER TABLE ky_thanh_toan ADD CONSTRAINT ky_thanh_toan_ben_thu_tien_check CHECK ((ben_thu_tien = ANY (ARRAY['hana'::text, 'doi_tac'::text])));
ALTER TABLE ky_thanh_toan ADD CONSTRAINT ky_thanh_toan_check CHECK (((ben_thu_tien <> 'doi_tac'::text) OR (doi_tac IS NOT NULL)));
ALTER TABLE ky_thanh_toan ADD CONSTRAINT ky_thanh_toan_pkey PRIMARY KEY (ky_id);
ALTER TABLE ky_thanh_toan ADD CONSTRAINT ky_thanh_toan_bao_gia_id_so_ky_key UNIQUE (bao_gia_id, so_ky);
ALTER TABLE ky_thanh_toan ADD CONSTRAINT ky_thanh_toan_ky_id_bao_gia_id_key UNIQUE (ky_id, bao_gia_id);
ALTER TABLE ky_thanh_toan ADD CONSTRAINT ky_thanh_toan_bao_gia_id_fkey FOREIGN KEY (bao_gia_id) REFERENCES bao_gia(bao_gia_id) ON DELETE RESTRICT;
ALTER TABLE ky_thanh_toan ADD CONSTRAINT ky_thanh_toan_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE phan_bo_thanh_toan ADD CONSTRAINT phan_bo_thanh_toan_so_tien_phan_bo_check CHECK ((so_tien_phan_bo > (0)::numeric));
ALTER TABLE phan_bo_thanh_toan ADD CONSTRAINT phan_bo_thanh_toan_pkey PRIMARY KEY (thanh_toan_id, ky_id);
ALTER TABLE phan_bo_thanh_toan ADD CONSTRAINT phan_bo_thanh_toan_bao_gia_id_fkey FOREIGN KEY (bao_gia_id) REFERENCES bao_gia(bao_gia_id) ON DELETE RESTRICT;
ALTER TABLE phan_bo_thanh_toan ADD CONSTRAINT phan_bo_thanh_toan_thanh_toan_id_bao_gia_id_fkey FOREIGN KEY (thanh_toan_id, bao_gia_id) REFERENCES thanh_toan(thanh_toan_id, bao_gia_id) ON DELETE RESTRICT;
ALTER TABLE phan_bo_thanh_toan ADD CONSTRAINT phan_bo_thanh_toan_ky_id_bao_gia_id_fkey FOREIGN KEY (ky_id, bao_gia_id) REFERENCES ky_thanh_toan(ky_id, bao_gia_id) ON DELETE RESTRICT;
ALTER TABLE phan_bo_thanh_toan ADD CONSTRAINT phan_bo_thanh_toan_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE mau_cham_soc ADD CONSTRAINT mau_cham_soc_check CHECK (((trang_thai <> 'da_duyet'::text) OR ((nguoi_duyet_id IS NOT NULL) AND (ngay_duyet IS NOT NULL))));
ALTER TABLE mau_cham_soc ADD CONSTRAINT mau_cham_soc_pkey PRIMARY KEY (mau_id);
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['du_kien'::text, 'hoan'::text, 'dang_thuc_hien'::text, 'hoan_thanh'::text, 'huy'::text])));
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_check CHECK (((ket_thuc_luc IS NULL) OR ((bat_dau_luc IS NOT NULL) AND (ket_thuc_luc > bat_dau_luc))));
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_check1 CHECK (((trang_thai <> 'hoan_thanh'::text) OR (ket_thuc_luc IS NOT NULL)));
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_pkey PRIMARY KEY (ca_id);
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_ca_id_khach_hang_id_key UNIQUE (ca_id, khach_hang_id);
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_khach_hang_id_fkey FOREIGN KEY (khach_hang_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_bac_si_id_fkey FOREIGN KEY (bac_si_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_co_so_id_fkey FOREIGN KEY (co_so_id) REFERENCES co_so(co_so_id) ON DELETE RESTRICT;
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_nguoi_ban_giao_id_fkey FOREIGN KEY (nguoi_ban_giao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_co_hoi_id_khach_hang_id_fkey FOREIGN KEY (co_hoi_id, khach_hang_id) REFERENCES co_hoi_dich_vu(co_hoi_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_tham_kham_id_co_hoi_id_fkey FOREIGN KEY (tham_kham_id, co_hoi_id) REFERENCES lan_tham_kham(tham_kham_id, co_hoi_id) ON DELETE RESTRICT;
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_bao_gia_id_co_hoi_id_fkey FOREIGN KEY (bao_gia_id, co_hoi_id) REFERENCES bao_gia(bao_gia_id, co_hoi_id) ON DELETE RESTRICT;
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_chi_tiet_bao_gia_id_bao_gia_id_fkey FOREIGN KEY (chi_tiet_bao_gia_id, bao_gia_id) REFERENCES chi_tiet_bao_gia(chi_tiet_bao_gia_id, bao_gia_id) ON DELETE RESTRICT;
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE mau_cham_soc ADD CONSTRAINT mau_cham_soc_phien_ban_check CHECK ((phien_ban > 0));
ALTER TABLE mau_cham_soc ADD CONSTRAINT mau_cham_soc_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['nhap'::text, 'da_duyet'::text, 'ngung_dung'::text])));
ALTER TABLE mau_cham_soc ADD CONSTRAINT mau_cham_soc_dich_vu_id_phien_ban_key UNIQUE (dich_vu_id, phien_ban);
ALTER TABLE mau_cham_soc ADD CONSTRAINT mau_cham_soc_dich_vu_id_fkey FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(dich_vu_id) ON DELETE RESTRICT;
ALTER TABLE mau_cham_soc ADD CONSTRAINT mau_cham_soc_nguoi_duyet_id_fkey FOREIGN KEY (nguoi_duyet_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE mau_cham_soc ADD CONSTRAINT mau_cham_soc_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE moc_cham_soc ADD CONSTRAINT moc_cham_soc_khoang_thoi_gian_sau_ca_check CHECK ((khoang_thoi_gian_sau_ca >= 0));
ALTER TABLE moc_cham_soc ADD CONSTRAINT moc_cham_soc_don_vi_check CHECK ((don_vi = ANY (ARRAY['ngay'::text, 'tuan'::text, 'thang'::text])));
ALTER TABLE moc_cham_soc ADD CONSTRAINT moc_cham_soc_pkey PRIMARY KEY (moc_id);
ALTER TABLE moc_cham_soc ADD CONSTRAINT moc_cham_soc_mau_id_fkey FOREIGN KEY (mau_id) REFERENCES mau_cham_soc(mau_id) ON DELETE RESTRICT;
ALTER TABLE moc_cham_soc ADD CONSTRAINT moc_cham_soc_vai_tro_phu_trach_fkey FOREIGN KEY (vai_tro_phu_trach) REFERENCES vai_tro(vai_tro_id) ON DELETE RESTRICT;
ALTER TABLE moc_cham_soc ADD CONSTRAINT moc_cham_soc_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE cham_soc_sau_ca ADD CONSTRAINT cham_soc_sau_ca_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['cho_thuc_hien'::text, 'hoan_thanh'::text, 'huy'::text])));
ALTER TABLE cham_soc_sau_ca ADD CONSTRAINT cham_soc_sau_ca_check CHECK (((trang_thai <> 'hoan_thanh'::text) OR (thoi_diem_thuc_te IS NOT NULL)));
ALTER TABLE cham_soc_sau_ca ADD CONSTRAINT cham_soc_sau_ca_pkey PRIMARY KEY (cham_soc_id);
ALTER TABLE cham_soc_sau_ca ADD CONSTRAINT cham_soc_sau_ca_ca_id_moc_id_key UNIQUE (ca_id, moc_id);
ALTER TABLE cham_soc_sau_ca ADD CONSTRAINT cham_soc_sau_ca_ca_id_fkey FOREIGN KEY (ca_id) REFERENCES ca_thuc_hien(ca_id) ON DELETE RESTRICT;
ALTER TABLE cham_soc_sau_ca ADD CONSTRAINT cham_soc_sau_ca_moc_id_fkey FOREIGN KEY (moc_id) REFERENCES moc_cham_soc(moc_id) ON DELETE RESTRICT;
ALTER TABLE cham_soc_sau_ca ADD CONSTRAINT cham_soc_sau_ca_nguoi_phu_trach_id_fkey FOREIGN KEY (nguoi_phu_trach_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE cham_soc_sau_ca ADD CONSTRAINT cham_soc_sau_ca_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_muc_uu_tien_check CHECK ((muc_uu_tien = ANY (ARRAY['binh_thuong'::text, 'cao'::text, 'khan_cap'::text])));
ALTER TABLE danh_gia ADD CONSTRAINT danh_gia_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['moi'::text, 'da_nhan'::text, 'dang_xu_ly'::text, 'da_dong'::text])));
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_check CHECK ((thoi_diem_tiep_nhan >= thoi_diem_bao));
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_check1 CHECK ((thoi_diem_dong >= thoi_diem_tiep_nhan));
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_check2 CHECK (((trang_thai = 'moi'::text) OR ((bac_si_nhan_id IS NOT NULL) AND (thoi_diem_tiep_nhan IS NOT NULL))));
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_check3 CHECK (((trang_thai <> 'da_dong'::text) OR ((thoi_diem_dong IS NOT NULL) AND (huong_xu_ly IS NOT NULL))));
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_pkey PRIMARY KEY (canh_bao_id);
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_ca_id_fkey FOREIGN KEY (ca_id) REFERENCES ca_thuc_hien(ca_id) ON DELETE RESTRICT;
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_bac_si_nhan_id_fkey FOREIGN KEY (bac_si_nhan_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE canh_bao_y_khoa ADD CONSTRAINT canh_bao_y_khoa_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE danh_gia ADD CONSTRAINT danh_gia_thang_diem_check CHECK ((thang_diem > 0));
ALTER TABLE danh_gia ADD CONSTRAINT danh_gia_check CHECK (((diem >= 0) AND (diem <= thang_diem)));
ALTER TABLE danh_gia ADD CONSTRAINT danh_gia_pkey PRIMARY KEY (danh_gia_id);
ALTER TABLE danh_gia ADD CONSTRAINT danh_gia_khach_hang_id_fkey FOREIGN KEY (khach_hang_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE danh_gia ADD CONSTRAINT danh_gia_nguoi_xu_ly_id_fkey FOREIGN KEY (nguoi_xu_ly_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE danh_gia ADD CONSTRAINT danh_gia_ca_id_khach_hang_id_fkey FOREIGN KEY (ca_id, khach_hang_id) REFERENCES ca_thuc_hien(ca_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE dong_y ADD CONSTRAINT dong_y_muc_dich_check CHECK ((muc_dich = ANY (ARRAY['thuc_hien_dich_vu'::text, 'luu_anh'::text, 'truyen_thong'::text, 'marketing'::text])));
ALTER TABLE dong_y ADD CONSTRAINT dong_y_trang_thai_check CHECK ((trang_thai = ANY (ARRAY['dong_y'::text, 'rut_lai'::text])));
ALTER TABLE dong_y ADD CONSTRAINT dong_y_check CHECK ((thoi_diem_rut_lai >= thoi_diem_dong_y));
ALTER TABLE dong_y ADD CONSTRAINT dong_y_check1 CHECK (((trang_thai = 'rut_lai'::text) = (thoi_diem_rut_lai IS NOT NULL)));
ALTER TABLE dong_y ADD CONSTRAINT dong_y_pkey PRIMARY KEY (dong_y_id);
ALTER TABLE dong_y ADD CONSTRAINT dong_y_khach_hang_id_fkey FOREIGN KEY (khach_hang_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE dong_y ADD CONSTRAINT dong_y_ca_id_khach_hang_id_fkey FOREIGN KEY (ca_id, khach_hang_id) REFERENCES ca_thuc_hien(ca_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE dong_y ADD CONSTRAINT dong_y_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE tai_lieu ADD CONSTRAINT tai_lieu_muc_bao_mat_check CHECK ((muc_bao_mat = ANY (ARRAY['noi_bo'::text, 'han_che'::text, 'y_khoa'::text])));
ALTER TABLE tai_lieu ADD CONSTRAINT tai_lieu_pkey PRIMARY KEY (tai_lieu_id);
ALTER TABLE tai_lieu ADD CONSTRAINT tai_lieu_khach_hang_id_fkey FOREIGN KEY (khach_hang_id) REFERENCES khach_hang(khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE tai_lieu ADD CONSTRAINT tai_lieu_nguoi_tai_id_fkey FOREIGN KEY (nguoi_tai_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE tai_lieu ADD CONSTRAINT tai_lieu_ca_id_khach_hang_id_fkey FOREIGN KEY (ca_id, khach_hang_id) REFERENCES ca_thuc_hien(ca_id, khach_hang_id) ON DELETE RESTRICT;
ALTER TABLE tai_lieu ADD CONSTRAINT tai_lieu_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE nhat_ky_truy_cap ADD CONSTRAINT nhat_ky_truy_cap_hanh_dong_check CHECK ((hanh_dong = ANY (ARRAY['xem'::text, 'them'::text, 'sua'::text, 'xoa'::text, 'tai_xuong'::text, 'xuat'::text])));
ALTER TABLE nhat_ky_truy_cap ADD CONSTRAINT nhat_ky_truy_cap_pkey PRIMARY KEY (nhat_ky_id);
ALTER TABLE nhat_ky_truy_cap ADD CONSTRAINT nhat_ky_truy_cap_nguoi_dung_id_fkey FOREIGN KEY (nguoi_dung_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE co_so ADD CONSTRAINT co_so_nguoi_tao_id_fkey FOREIGN KEY (nguoi_tao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_khong_trung_bac_si EXCLUDE USING gist (bac_si_id WITH =, tstzrange(bat_dau, ket_thuc) WITH &&) WHERE (((bac_si_id IS NOT NULL) AND (trang_thai = ANY (ARRAY['cho_xac_nhan'::text, 'da_xac_nhan'::text, 'da_den'::text]))));
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_khong_trung_phong EXCLUDE USING gist (co_so_id WITH =, phong WITH =, tstzrange(bat_dau, ket_thuc) WITH &&) WHERE (((phong IS NOT NULL) AND (trang_thai = ANY (ARRAY['cho_xac_nhan'::text, 'da_xac_nhan'::text, 'da_den'::text]))));
ALTER TABLE giao_dich_sepay ADD CONSTRAINT giao_dich_sepay_so_tien_check CHECK ((so_tien >= (0)::numeric));
ALTER TABLE giao_dich_sepay ADD CONSTRAINT giao_dich_sepay_ket_qua_check CHECK ((ket_qua = ANY (ARRAY['khop'::text, 'chua_khop'::text, 'da_xu_ly_tay'::text, 'bo_qua'::text])));
ALTER TABLE giao_dich_sepay ADD CONSTRAINT giao_dich_sepay_pkey PRIMARY KEY (sepay_id);
ALTER TABLE giao_dich_sepay ADD CONSTRAINT giao_dich_sepay_thanh_toan_id_fkey FOREIGN KEY (thanh_toan_id) REFERENCES thanh_toan(thanh_toan_id) ON DELETE RESTRICT;
ALTER TABLE giao_dich_sepay ADD CONSTRAINT giao_dich_sepay_nguoi_xu_ly_id_fkey FOREIGN KEY (nguoi_xu_ly_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE bao_gia ADD CONSTRAINT bao_gia_nguoi_duyet_id_fkey FOREIGN KEY (nguoi_duyet_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_sale_phu_trach_id_fkey FOREIGN KEY (sale_phu_trach_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE thanh_toan ADD CONSTRAINT thanh_toan_hang_muc_bao_gia_fk FOREIGN KEY (chi_tiet_bao_gia_id, bao_gia_id) REFERENCES chi_tiet_bao_gia(chi_tiet_bao_gia_id, bao_gia_id);
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_nguoi_bao_id_fkey FOREIGN KEY (nguoi_bao_id) REFERENCES nhan_vien(nhan_vien_id) ON DELETE RESTRICT;
ALTER TABLE ca_thuc_hien ADD CONSTRAINT ca_thuc_hien_lich_hen_fk FOREIGN KEY (lich_hen_id, co_hoi_id, khach_hang_id) REFERENCES lich_hen(lich_hen_id, co_hoi_id, khach_hang_id);
ALTER TABLE lich_hen ADD CONSTRAINT lich_hen_id_khach_hang_id_key UNIQUE (lich_hen_id, khach_hang_id);
ALTER TABLE tai_lieu ADD CONSTRAINT tai_lieu_lich_hen_fk FOREIGN KEY (lich_hen_id, khach_hang_id) REFERENCES lich_hen(lich_hen_id, khach_hang_id);