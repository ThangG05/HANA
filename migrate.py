import os
from dotenv import load_dotenv
from supabase import create_client

load_dotenv()

old_sb = create_client(os.getenv("URL_PROJECT_CU"), os.getenv("SERVICE_ROLE_KEY_CU"))
new_sb = create_client(os.getenv("URL_PROJECT_MOI"), os.getenv("SERVICE_ROLE_KEY_MOI"))

tables = [
    "co_so", "nguon_khach", "quyen_vai_tro", "nhan_vien", "nhan_vien_vai_tro",
    "khach_hang", "dich_vu", "lan_tham_kham", "co_hoi_dich_vu", "bao_gia",
    "chi_tiet_bao_gia", "thanh_toan", "hang_muc_bao_gia", "ca_thuc_hien",
    "lich_hen", "ky_thanh_toan", "giao_dich_sepay", "phan_bo_thanh_toan",
    "canh_bao_y_khoa", "dong_y", "mau_cham_soc", "moc_cham_soc",
    "cham_soc_sau_ca", "danh_gia", "lich_su_trang_thai", "nhat_ky_truy_cap",
    "cong_viec", "tai_lieu"
]

for _ in range(2):
    for table in tables:
        try:
            res = old_sb.table(table).select("*").execute()
            if res.data:
                new_sb.table(table).upsert(res.data).execute()
                print(f"[OK] {table}: {len(res.data)} dòng")
        except Exception as e:
            print(f"[CHỜ VÒNG 2] {table}: {e}")