# Quy tắc HANA đã cung cấp — triển khai nội bộ

Ngày ghi nhận: 15/11/2026. Tài liệu này ghi lại quyết định khách hàng để nhóm phát triển và người nghiệm thu đối chiếu. Mẫu hồ sơ y khoa tại liên kết Claude artifact chưa truy cập được bằng công cụ dự án; cần bản PDF/Word trước khi định nghĩa từng phiếu.

## Đã triển khai trong code

- Một cơ sở vận hành; cấu trúc dữ liệu vẫn hỗ trợ cơ sở để giữ lịch sử. Nhân sự làm việc cố định.
- Tư vấn viên lập báo giá nháp. Quản lý duyệt và gửi mọi báo giá, có lưu người duyệt/thời điểm. Hủy báo giá đã gửi cũng cần quản lý. Ngày hết hạn phải được nhập trước khi duyệt.
- Lễ tân/thu ngân xác nhận giao dịch. Khoản chờ xác nhận chưa được tính thực thu. Mỗi khoản thu gắn một sale và một hạng mục, không chia tỷ lệ; giao dịch cũ không gắn sale được hiển thị riêng. Doanh số sale tính theo ngày **xác nhận tiền**, trừ khoản hoàn thành công.
- Sale có việc báo lịch bác sĩ trước 21:00 ngày trước lịch. Ghi người báo, thời điểm và báo trễ. Ca thực hiện tối đa 8 lịch/bác sĩ/ngày; gợi ý 50 phút, có thể chỉnh giờ kết thúc. Lịch trùng bác sĩ/phòng tiếp tục được ràng buộc ở DB.
- Ca thực hiện mới gắn với lịch loại `thuc_hien` đã xác nhận, đúng khách/cơ hội/bác sĩ/cơ sở. Đổi lịch sẽ chuyển ca đang dự kiến sang lịch mới. Khách rời cơ sở được ghi khi hoàn thành lịch; một hạng mục chỉ hiển thị là đã chốt thành công khi ca hoàn thành **và** lượt hẹn đã kết thúc.
- Lễ tân tải ảnh trước/sau lên bucket riêng tư sau khi khách check-in. Ảnh gắn lịch hẹn; ảnh sau phải gắn ca hoàn thành. Xem ảnh qua URL hiệu lực 60 giây, có nhật ký truy cập.
- Khi khách hủy hoặc không đến, lịch sinh một việc gọi hẹn lại cho sale trong ngày; ca dự kiến gắn với lịch đó được hủy, ca đã bắt đầu/hoàn thành không thể bị hủy qua lịch. Quản lý có màn hình thêm/sửa/ngừng dùng dịch vụ và nguồn khách; dữ liệu cũ vẫn được giữ.

## Chờ HANA bổ sung/chốt

- Trường hợp sale trực tiếp nhận tiền và thời điểm lễ tân xác nhận bàn giao; quy tắc thu thiếu, trả sau, hủy dịch vụ và hoàn tiền ảnh hưởng đến doanh số.
- Bill là phiếu nội bộ hay hóa đơn điện tử; chưa tích hợp phát hành hóa đơn.
- Số phòng, số ca cùng khung giờ và khoảng đệm theo dịch vụ. `HANA_LICH_MAC_DINH_PHUT=50`, `HANA_BAC_SI_TOI_DA_CA_NGAY=8` là cấu hình hiện tại.
- Bộ mẫu bệnh án và người duyệt pháp lý. Nội dung chuyên môn bác sĩ đã xem nhưng chưa có mẫu chính thức để code các phiếu; hiện chỉ có trường ghi chép y khoa và ảnh theo ca/lượt.
- File khách đã ẩn danh và bộ hồ sơ mẫu để thiết kế nhập dữ liệu. Ảnh Zalo cũ chưa đối chiếu đúng khách/đúng lần nên chưa nhập hàng loạt.

## Thứ tự đưa lên môi trường dùng chung

Với môi trường mới, sao lưu DB và Storage, rà soát `backend/db/migrations/010_hana_operational_rules.sql` và `011_source_catalog_permissions.sql`, áp dụng SQL theo thứ tự một lần, cấu hình khóa Supabase service role chỉ trên backend, rồi triển khai backend/frontend cùng phiên bản. Database trong `.env` của workspace đã chạy cả hai migration ngày 16/11/2026. Không triển khai frontend mới trước migration vì API yêu cầu cột và quyền mới. Không đưa dữ liệu khách thật vào seed/Git.
