# Hana Premium CRM

Monorepo gồm `frontend/` (Next.js), `backend/` (NestJS + Prisma) và PostgreSQL/Supabase. Frontend và backend chạy ở hai terminal riêng.

## Khởi động

1. Cài dependency ở thư mục gốc: `corepack pnpm install`.
2. Tạo `.env` từ `.env.example`, điền URL/khóa của môi trường riêng. Không đưa `.env` vào Git.
3. Database mới: theo [hướng dẫn migration](backend/db/migrations/README.md). Database đang dùng phải áp dụng lần lượt các migration mới chưa chạy. Không chạy baseline `000` trên database hiện có.
4. Backend:

   ```cmd
   cd /d E:\HANA\HanaPremiumCRM\backend
   corepack pnpm db:generate
   corepack pnpm dev
   ```

5. Frontend ở terminal thứ hai:

   ```cmd
   cd /d E:\HANA\HanaPremiumCRM\frontend
   corepack pnpm dev
   ```

Mở `http://localhost:3000`. Mọi API nghiệp vụ yêu cầu phiên đăng nhập Supabase và kiểm tra quyền ở backend. Tạo tài khoản Auth/nhân viên/vai trò theo môi trường; dự án không lưu mật khẩu mẫu trong repository.

## Nghiệp vụ đã có

- Khách hàng, nguồn khách, nhiều cơ hội dịch vụ, tương tác và công việc theo dõi.
- Lịch hẹn, chống trùng bác sĩ/phòng, giới hạn ca bác sĩ, báo lịch trước 21h, check-in, đổi/hủy và gọi hẹn lại.
- Lần khám, ghi nhận đồng ý, báo giá có duyệt của quản lý, thu tiền/công nợ/doanh số thực thu theo sale.
- Ca thực hiện, mốc chăm sóc sau ca, cảnh báo y khoa và ảnh điều trị lưu riêng tư.
- Quản lý danh mục dịch vụ và nguồn khách; ngừng dùng không xóa lịch sử.

Quy tắc HANA đã cung cấp và những điểm còn chờ chốt nằm trong [HANA-Quy-tac-da-chot-2026-11.md](HANA-Quy-tac-da-chot-2026-11.md). Quy ước nhóm nằm trong [Kien_truc_code.md](Kien_truc_code.md).

## Lưu ý database

Schema được quản lý bằng SQL trong `backend/db/migrations/`. `prisma db pull` sẽ ghi lại `backend/prisma/schema.prisma` từ trạng thái DB hiện tại và có thể làm mất thay đổi code chưa áp dụng. Không dùng `prisma migrate` cho dự án này. Sau khi thêm migration, áp dụng SQL và chạy `corepack pnpm db:generate` trong `backend/`.



himassolp2005


| Vai trò | Email đăng nhập | Mật khẩu mới |
| --- | --- | --- |
| Quản lý | `quanly@hana.test` | `2s0dJ-Fco1e2UP6lPH6rywG_SPLYKrtI` |
| Tư vấn | `tuvan@hana.test` | `okbmhNOwCAyI_AKjNRP6i_R0F2qkyDIN` |
| Bác sĩ | `bacsi@hana.test` | `PdZKiUVb3Wsl9WMLUL_BKzPK2F2nHWNI` |
| Điều dưỡng/CSKH | `dieuduong@hana.test` | `OdzxqMO0SX_qvIoYqfwQO5_XcPuI-HtP` |