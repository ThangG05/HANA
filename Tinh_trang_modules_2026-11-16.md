# Tình trạng module HANA CRM — 16/11/2026

Tài liệu này đối chiếu backlog `Hana-Premium-CRM-Phan-tich-va-chia-task.md` với code hiện tại. “Có luồng” nghĩa là có API/UI nội bộ, chưa đồng nghĩa đã UAT với HANA.

| Nhóm | Tình trạng | Việc còn lại |
| --- | --- | --- |
| Khách hàng, cơ hội, tương tác, công việc | Có luồng chính | File khách cũ đã ẩn danh chưa được HANA gửi; form/webhook cần thông số nguồn. |
| Lịch hẹn và ca | Có luồng chính | HANA chưa chốt phòng, số ca cùng khung giờ, khoảng đệm theo dịch vụ. Luồng hủy/không đến đã tạo việc gọi lại và hủy ca dự kiến cùng lịch. |
| Danh mục dịch vụ, nguồn khách | Quản lý được thêm/sửa/ngừng dùng từ UI | Nhân sự/tài khoản Auth chưa có màn hình quản trị; tạo tài khoản cần quy trình cấp quyền và khóa an toàn. |
| Thăm khám, đồng ý, hồ sơ y khoa | Có dữ liệu khám/đồng ý và ảnh theo lượt | Bộ phiếu bệnh án chính thức, nội dung tối thiểu và người duyệt pháp lý chưa được cung cấp dưới dạng đọc được để code từng phiếu. |
| Báo giá, thu tiền, công nợ, doanh số sale | Có luồng chính | Quy tắc hoàn tiền/hủy dịch vụ/thu thiếu, bill hay hóa đơn điện tử và cách tính thưởng sale chưa chốt. Doanh số hiện là báo cáo tiền thực thu, khoản hoàn trừ tạm vào sale giao dịch gốc. |
| Chăm sóc sau ca, cảnh báo y khoa | Có API/UI nội bộ và mẫu chăm sóc duyệt | Cần HANA duyệt lịch mốc theo dịch vụ; chưa có kênh tự gửi ra ngoài. |
| Tích hợp và tự động gửi | Chỉ tạo việc nhắc nội bộ | Chờ nhà cung cấp Zalo/SMS/email, mẫu tin, quyền gửi và thông số webhook. Tương tác hội nhóm/đối thủ chưa thuộc luồng đã chốt. |
| Báo cáo, xuất dữ liệu | Có dashboard vận hành và doanh số thực thu | KPI/phễu cần định nghĩa được HANA duyệt; xuất file cần chốt phạm vi dữ liệu và duyệt của quản lý. |

## Môi trường

- Database trong `.env` đã áp dụng migration `010` và `011` ngày 16/11/2026. Môi trường khác cần áp dụng theo thứ tự.
- Kho ảnh riêng tư cần `SUPABASE_SERVICE_ROLE_KEY` ở backend; `.env` hiện tại chưa có khóa này nên upload ảnh chưa hoạt động.
- Tài liệu `README.md` đã cập nhật cách chạy; không dùng `prisma db pull` làm bước khởi động.
