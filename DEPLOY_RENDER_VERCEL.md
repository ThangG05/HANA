# Triển khai HANA CRM lên Render và Vercel

Repository này là monorepo: API NestJS chạy trên Render, giao diện Next.js chạy trên Vercel, PostgreSQL/Auth/Storage dùng Supabase. Render blueprint hiện chọn gói **Free** để dựng thử; không dùng cấu hình này để lưu hồ sơ bệnh nhân thật. Trước khi vận hành thật, chọn gói dịch vụ phù hợp, bật các biện pháp bảo vệ dữ liệu và nghiệm thu quyền truy cập.

## 1. Kiểm tra Supabase trước khi deploy

1. Mở `.env` cục bộ và xác nhận `DATABASE_URL` với `SUPABASE_URL` thuộc cùng project Supabase. Đối chiếu project ref trong host PostgreSQL pooler với hostname `SUPABASE_URL`.
2. Không commit hoặc gửi các giá trị trong `.env`. `SUPABASE_SERVICE_ROLE_KEY` chỉ được đặt trong Render, phía backend. Không thêm khóa này vào Vercel hoặc biến `NEXT_PUBLIC_*`.
3. Nếu đây là project Supabase mới, dựng schema theo `backend/db/migrations/README.md`: baseline `000`, dữ liệu quyền `001`, rồi các migration sau baseline như `010`, `011`. Với database đã có dữ liệu, chỉ chạy các migration còn thiếu, đúng thứ tự; không chạy lại baseline lên database đang sử dụng.
4. Bật Email/Password trong Supabase Auth. Sau khi có domain Vercel, cập nhật **Site URL** và **Redirect URLs** ở Auth URL Configuration. Dùng URL chính thức; thêm preview URL chỉ khi thật sự cần.
5. Nếu cần ảnh điều trị, tạo/cấu hình khóa `SUPABASE_SERVICE_ROLE_KEY` an toàn cho backend. Nếu chưa có khóa này, các thao tác ảnh sẽ chưa dùng được.

## 2. Deploy API lên Render

1. Đẩy commit chứa `render.yaml`, `.node-version` và thay đổi backend lên nhánh GitHub `main`.
2. Trong Render, chọn **New → Blueprint**, kết nối repository `ThangG05/HANA`, chọn nhánh `main` và file `render.yaml` ở thư mục gốc.
3. Render sẽ tạo service `hana-premium-crm-api`. Khi được hỏi, điền các biến `sync: false` trong trang Environment của service:

| Tên biến | Giá trị đặt ở đâu |
| --- | --- |
| `DATABASE_URL` | Connection string PostgreSQL của đúng project Supabase. Dùng pooler connection phù hợp với backend chạy thường trực. |
| `SUPABASE_URL` | Project URL của cùng project Supabase. |
| `SUPABASE_ANON_KEY` | Publishable/anon key của project đó. |
| `SUPABASE_SERVICE_ROLE_KEY` | Service-role secret; chỉ phía Render/backend. Cần cho upload ảnh. |
| `WEB_ORIGIN` | URL production của Vercel, ví dụ `https://hana-premium-crm.vercel.app`; không có dấu `/` cuối. |

Blueprint cũng khai báo `HANA_PRIVATE_BUCKET=hana-private-clinical`; `PORT` do Render tự cấp. Không tự đặt `API_PORT` trên Render. Sau khi build thành công, kiểm tra `https://<ten-service>.onrender.com/api/health`; kết quả mong đợi có `status: ok`.

## 3. Deploy frontend lên Vercel

1. Trong Vercel, chọn **Add New → Project**, import cùng repository và chọn **Root Directory = `frontend`**.
2. Bật **Include source files outside of the Root Directory in the Build Step** để Vercel đọc `pnpm-workspace.yaml`, lockfile và package gốc.
3. `frontend/vercel.json` đã đặt lệnh cài workspace và build Next.js. Framework phải là Next.js. Đặt các biến sau cho **Production**; thêm vào Preview chỉ khi preview được phép gọi API:

| Tên biến | Giá trị |
| --- | --- |
| `NEXT_PUBLIC_API_URL` | `https://<ten-service>.onrender.com/api` |
| `SUPABASE_URL` | Project URL Supabase đang dùng cho backend. |
| `SUPABASE_ANON_KEY` | Publishable/anon key cùng project. |

Next config dùng `SUPABASE_URL` và `SUPABASE_ANON_KEY` để đóng gói cấu hình Auth công khai. Không đặt `DATABASE_URL` hay `SUPABASE_SERVICE_ROLE_KEY` trên Vercel.

4. Bấm deploy, chờ build hoàn tất và mở URL `.vercel.app`. Kiểm tra màn hình đăng nhập được tải bình thường.
5. Quay lại Render, đặt `WEB_ORIGIN` bằng URL production chính xác của Vercel, lưu và redeploy API nếu Render yêu cầu. Giá trị CORS phải trùng scheme, hostname và không có dấu `/` cuối.
6. Đăng nhập bằng tài khoản Auth đã liên kết với `nhan_vien` trong đúng database. Kiểm tra `/api/health`, đăng nhập, danh sách khách hàng, tạo dữ liệu thử không nhạy cảm và xác nhận upload ảnh nếu đã cấu hình Storage.

## 4. Lưu ý khi vận hành

- Mọi lần cập nhật lên `main` có thể kích hoạt deploy tự động trên cả Render và Vercel.
- Nếu thay Supabase project, cập nhật đồng thời `DATABASE_URL`, `SUPABASE_URL`, anon key ở cả hai host; kiểm tra migration và liên kết `auth_user_id` trước khi cho nhân viên đăng nhập.
- Nếu frontend báo không kết nối được API, kiểm tra `NEXT_PUBLIC_API_URL`, trạng thái Render và `WEB_ORIGIN`.
- Nếu đăng nhập báo sai email/mật khẩu dù thông tin đúng, kiểm tra `SUPABASE_URL` và anon key ở Vercel có trỏ cùng project với Auth users trong Supabase.
- Render Free có thể ngủ khi không có truy cập và làm request đầu tiên chậm. Chọn gói production phù hợp trước khi đưa quy trình phòng khám hoặc dữ liệu cá nhân/y tế vào dùng thật.
- Không đưa thông tin bệnh nhân, ảnh điều trị hoặc mật khẩu vào log deploy, ticket công khai hay repository.

## 5. Trạng thái đã cấu hình trong repository

- `render.yaml`: blueprint dịch vụ API Render, vùng Singapore, build/start command và health check.
- `frontend/vercel.json`: lệnh cài workspace và build frontend trên Vercel.
- `.node-version`: cố định phiên bản Node để môi trường deploy nhất quán.
- `backend/src/main.ts`: đọc `PORT` của Render và lắng nghe trên `0.0.0.0`.

Các dịch vụ cloud chỉ được tạo sau khi repository này đã có commit trên GitHub và tài khoản Render/Vercel đã liên kết. Giá trị secrets phải nhập trực tiếp trong bảng điều khiển của từng nhà cung cấp.
