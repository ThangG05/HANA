# Hướng dẫn sử dụng HANA Premium CRM

> Tài liệu cho nhân viên vận hành phòng khám HANA, cập nhật theo giao diện và API hiện có ngày 25/11/2026. Các tính năng đã có luồng nội bộ vẫn cần được HANA nghiệm thu trước khi dùng chính thức. Hệ thống hiện phục vụ một cơ sở tại 276 Cao Thắng, Quận 10; giờ hiển thị theo Việt Nam.

## 1. Bắt đầu sử dụng

1. Mở địa chỉ CRM do nhóm triển khai cung cấp. Khi chạy trên máy phát triển, địa chỉ mặc định là `http://localhost:3000`.
2. Đăng nhập bằng tài khoản nhân viên được quản trị viên cấp. Tài khoản phải được gắn với hồ sơ nhân viên và quyền phù hợp; hiện chưa có màn hình tự tạo tài khoản trong CRM.
3. Sau khi đăng nhập, mở **Tổng quan** để xem lịch hôm nay, việc cần làm và các số liệu trong phạm vi quyền của mình.
4. Dùng menu bên trái để chuyển chức năng. Ô tìm kiếm chung dùng để tìm khách hàng. Nếu không thấy nút hoặc hồ sơ, kiểm tra quyền và người phụ trách với quản lý.
5. Kết thúc ca làm việc, đăng xuất khỏi tài khoản; không dùng chung tài khoản nhân viên.

### Menu chính

| Nhóm | Màn hình | Dùng để làm gì |
| --- | --- | --- |
| Không gian làm việc | **Tổng quan** | Theo dõi tình hình trong ngày. |
| Không gian làm việc | **Khách hàng** | Tìm, tạo, sửa hồ sơ; xem lịch sử liên hệ, đồng ý và các cơ hội. |
| Không gian làm việc | **Cơ hội dịch vụ** | Theo dõi từng nhu cầu dịch vụ từ tư vấn đến chăm sóc sau ca. |
| Không gian làm việc | **Lịch hẹn** | Xem lịch trong ngày, đặt lịch, check-in, đổi/hủy lịch. |
| Không gian làm việc | **Công việc** | Theo dõi việc cần làm và quá hạn. |
| Chuyên môn & vận hành | **Tra cứu lịch hẹn** | Tìm lịch theo nhiều ngày và điều kiện. |
| Chuyên môn & vận hành | **Chăm sóc sau ca** | Theo dõi mốc chăm sóc và cảnh báo bác sĩ. |
| Chuyên môn & vận hành | **Mẫu chăm sóc** | Soạn, duyệt, quản lý mốc chăm sóc theo dịch vụ. |
| Chuyên môn & vận hành | **Danh mục dịch vụ**, **Nguồn khách** | Quản lý dữ liệu dùng chung. |
| Tài chính | **Công nợ khách hàng** | Xem khoản còn phải thu. |
| Tài chính | **Chờ xác nhận** | Xử lý khoản chuyển khoản chưa xác nhận về tiền. |
| Tài chính | **Doanh số sale** | Xem khoản thực thu và hoàn tiền theo sale. |

## 2. Vai trò và phạm vi thao tác

Hệ thống có các vai trò **Quản lý**, **Tư vấn viên (sale)**, **Lễ tân**, **Bác sĩ**, **Điều dưỡng/CSKH** và **Thu ngân**. Quyền cụ thể do hệ thống cấp theo từng chức năng; một người có thể có nhiều vai trò. Bảng dưới mô tả trách nhiệm nghiệp vụ, không thay thế cấu hình quyền:

| Vai trò | Công việc chính |
| --- | --- |
| Quản lý | Phân công hoặc đổi người phụ trách; duyệt báo giá, giảm giá, hoàn tiền và mẫu chăm sóc; quản lý danh mục. |
| Tư vấn viên | Tiếp nhận khách, ghi liên hệ, tạo cơ hội và công việc, đặt và báo lịch bác sĩ, phối hợp báo giá, theo sát khách hủy/hoãn. |
| Lễ tân | Tiếp nhận khách đến, cập nhật trạng thái lịch, kiểm tra đúng khách/lượt điều trị trước khi nhập ảnh. |
| Bác sĩ | Ghi lần khám và nội dung y khoa của ca; xem, xử lý cảnh báo chuyên môn. |
| Điều dưỡng/CSKH | Nhận mốc chăm sóc, liên hệ khách, ghi phản hồi và báo bác sĩ khi có dấu hiệu bất thường. |
| Thu ngân | Ghi tiền đã thu, đối chiếu giao dịch chờ xác nhận, theo dõi công nợ. |

**Nguyên tắc quyền:** nội dung y khoa và ảnh chỉ mở cho người có quyền tương ứng. Mỗi lần xem/sửa hồ sơ y khoa được ghi nhật ký. Việc duyệt và thay người phụ trách thuộc quản lý. Nếu một thao tác không hiện trên màn hình, không mượn tài khoản người khác để làm thay.

## 3. Luồng chuẩn từ khách mới đến chăm sóc sau ca

`Tương tác Fanpage/khách cũ → Tìm hoặc tạo hồ sơ khách → Tạo cơ hội cho dịch vụ quan tâm → Ghi liên hệ và hẹn khám → Báo lịch bác sĩ → Khách đến, lễ tân tiếp nhận → Bác sĩ ghi lần khám → Lập và duyệt báo giá → Khách chấp nhận → Thu tiền và lên lịch ca → Thực hiện, hoàn tất ca → Chăm sóc sau ca`

Một khách hàng có thể có **nhiều cơ hội dịch vụ**, mỗi cơ hội theo dõi một nhu cầu riêng. Ghi nhận “Khách đã chấp nhận” báo giá chỉ thể hiện sự đồng ý với báo giá. Dịch vụ chỉ được coi là thực tế hoàn tất sau khi khách đến và ca được thực hiện xong. **Doanh số là tiền thực thu đã xác nhận**, không phải giá báo hoặc số tiền khách hứa trả.

## 4. Khách hàng và tiếp nhận

1. Vào **Khách hàng**, tìm trước bằng họ tên, số điện thoại, email hoặc Zalo để tránh trùng hồ sơ.
2. Nếu chưa có, chọn **Thêm khách hàng**. Nhập họ tên và ít nhất một kênh liên hệ, sau đó bổ sung ngày sinh, khu vực, kênh/khung giờ liên hệ ưu tiên và nguồn đầu tiên nếu biết.
3. Nếu hệ thống báo trùng số điện thoại/email, mở hồ sơ có sẵn để đối chiếu. Chỉ chọn **Vẫn lưu** khi chắc chắn là người khác dùng chung thông tin liên hệ. CRM không tự gộp hồ sơ trùng.
4. Mở hồ sơ khách để sửa thông tin, xem cơ hội, lịch hẹn, lịch sử liên hệ, công việc và mục **Đồng ý của khách hàng**.
5. Từ hồ sơ khách, chọn **Tạo cơ hội**; chọn dịch vụ quan tâm, nguồn, mong muốn và ngân sách dự kiến. Nếu khách quan tâm nhiều dịch vụ, tạo cơ hội riêng khi cần phân công và theo dõi riêng.

Nguồn khách có thể là Fanpage Mai Phương Hana, khách cũ hoặc nguồn khác đã được quản lý tạo trong danh mục. Khi tư vấn, ghi đúng tình trạng và phạm vi chuyên môn; quyết định y khoa thuộc bác sĩ.

### Ghi lịch sử liên hệ và công việc

- Trong hồ sơ khách hoặc cơ hội, dùng **Ghi nhận liên hệ** sau mỗi cuộc gọi/tin nhắn/tương tác quan trọng. Ghi nội dung, tình trạng và bước tiếp theo để người nhận bàn giao đọc được.
- Dùng **Thêm việc** cho lời hứa gọi lại, xác nhận lịch, báo bác sĩ, gửi báo giá hoặc chăm sóc. Đặt hạn và người phụ trách rõ ràng.
- Vào **Công việc** để lọc việc của mình, việc đang làm và quá hạn. Chọn **Bắt đầu** rồi **Hoàn thành**; khi hoàn thành phải ghi kết quả cụ thể.
- Nếu hai sale cùng chăm sóc, quản lý phân công rõ người phụ trách ở từng cơ hội; ghi phần việc của người còn lại trong lịch sử liên hệ/công việc. Khi thu tiền phải chọn đúng sale và đúng hạng mục của khoản đó; hệ thống không chia tỷ lệ giữa hai sale.

## 5. Cơ hội dịch vụ

Mở **Cơ hội dịch vụ** để xem danh sách theo giai đoạn, sau đó chọn một cơ hội để làm việc trên cùng một màn hình: **Lịch hẹn → Thăm khám → Báo giá → Ca thực hiện → Chăm sóc sau ca → Thanh toán**, kèm công việc và lịch sử liên hệ.

Các giai đoạn chính là **Mới → Đang tư vấn → Đã hẹn → Đã khám → Đã đồng ý báo giá → Đang hậu phẫu → Hoàn tất**. Nhánh **Cần nuôi dưỡng** hoặc **Ngừng chăm sóc** yêu cầu ghi lý do. Chỉ các bước hợp lệ mới hiện nút chuyển; hệ thống kiểm tra lại điều kiện ở máy chủ. Không chuyển sang **Hoàn tất** chỉ vì đã thu cọc hoặc đã chấp nhận báo giá.

Khi đổi sale phụ trách hoặc điều chỉnh phân công, chuyển cho quản lý xử lý tại phần phân công của cơ hội. Lịch sử trạng thái và người thực hiện được lưu lại.

## 6. Lịch hẹn, tiếp nhận và ảnh

### Đặt và điều phối lịch

1. Vào **Lịch hẹn → Tạo lịch hẹn** để tìm khách/cơ hội, hoặc mở cơ hội rồi chọn **Đặt lịch**.
2. Chọn loại **Khám**, **Thực hiện** hoặc **Tái khám**; nhập giờ bắt đầu/kết thúc, bác sĩ và phòng nếu đã xác định. Form gợi ý 50 phút; thời lượng thực tế có thể sửa.
3. Xem lịch trong ngày theo khung giờ, dùng **Tra cứu lịch hẹn** để tìm rộng hơn. Hệ thống kiểm tra trùng lịch bác sĩ/phòng và giới hạn tối đa 8 ca thực hiện mỗi bác sĩ trong ngày.
4. Sale hoàn thành báo lịch cho bác sĩ trước **21:00 tối hôm trước**. Sau khi thực sự liên hệ, bấm **Đã báo bác sĩ** trên lịch; nút này ghi nhận việc đã báo, không tự gửi tin cho bác sĩ.
5. Khi khách xác nhận, bấm **Xác nhận**. Khi khách tới cơ sở, lễ tân bấm **Khách đã đến**, sau đó bàn giao đúng bộ phận.
6. Nếu khách dời lịch, chọn **Đổi lịch**. Nếu hủy, chọn **Hủy lịch** và nhập lý do. Nếu không đến, chọn **Không đến**. Các trường hợp này cần sale tiếp tục liên hệ; CRM tạo việc gọi hẹn lại theo luồng hiện có.
7. Chỉ bấm **Hoàn thành** khi lượt hẹn thực tế kết thúc. Với lịch thực hiện, các ca gắn với lịch phải hoàn thành theo điều kiện hệ thống.

Quy tắc số phòng, số ca cùng một khung giờ và khoảng đệm theo từng dịch vụ vẫn chưa được HANA chốt. Nhân viên cần phối hợp thủ công để tránh khách chờ lâu.

### Ảnh trước/sau điều trị

Sau khi khách được đánh dấu **Đã đến**, mở lịch và chọn **Ảnh điều trị**. Lễ tân kiểm tra đúng người, đúng lượt đến và đúng ca trước khi tải ảnh JPEG/PNG/WebP tối đa 10 MB. Ảnh sau điều trị phải gắn với ca đã hoàn thành. Ảnh được lưu ở kho riêng tư; nếu tải ảnh báo lỗi cấu hình, báo nhóm triển khai kiểm tra khóa lưu trữ backend. Không tải ảnh Zalo cũ lên khi chưa đối chiếu đúng khách và lần điều trị.

## 7. Thăm khám và ghi nhận đồng ý

Tại cơ hội, bác sĩ chọn **Ghi lần khám** và nhập tiền sử, dị ứng, kết quả thăm khám, phương án đề xuất, kết luận/điều kiện thực hiện; có thể nhập mã hồ sơ y khoa ngoài. Tư vấn viên chỉ lập báo giá sau khi đã có lần khám làm căn cứ. Hồ sơ khám không sửa được sau khi báo giá liên quan đã gửi khách. Nội dung y khoa được giới hạn quyền xem và có nhật ký truy cập.

Trong hồ sơ khách, mục **Đồng ý của khách hàng** ghi mục đích đồng ý (thực hiện dịch vụ, lưu ảnh, dùng ảnh truyền thông, liên hệ marketing), phiên bản nội dung khách đã xem và bằng chứng như mã phiếu ký. Khi khách rút lại, chọn **Ghi rút lại** để giữ lịch sử. Đây là bản ghi nhận sự đồng ý; **chưa thay thế bộ phiếu y khoa/pháp lý chính thức** đang chờ HANA rà soát và duyệt.

## 8. Báo giá và phê duyệt

1. Trong cơ hội đã có lần khám, chọn **Lập báo giá**. Chọn lần khám, thêm từng hạng mục dịch vụ, số lượng, đơn giá, giảm giá và **ngày hết hiệu lực**.
2. Kiểm tra tổng tiền và gửi quản lý duyệt. Chỉ người có quyền duyệt mới dùng nút **Duyệt và gửi khách**. Nút này chuyển trạng thái báo giá trong CRM và ghi người duyệt; việc gửi bản báo giá ra kênh ngoài phải thực hiện riêng.
3. Khi khách đã xác nhận thực sự, bấm **Khách đã chấp nhận**. Không bấm thay cho khách khi chỉ mới tư vấn hoặc hẹn trả lời.
4. Nếu thay đổi hạng mục/giá sau khi đã gửi, dùng **Tạo phiên bản mới**; phiên bản cũ được giữ để đối chiếu. Quản lý xử lý hủy báo giá khi cần.

**Lưu ý hiện tại:** phải nhập hạn hiệu lực để quản lý duyệt. Nếu giao diện gợi ý bỏ trống để mặc định 14 ngày, vẫn hãy nhập ngày cụ thể vì API hiện yêu cầu trường này. Mọi giảm giá và báo giá cần quản lý duyệt theo quy tắc HANA.

## 9. Thu tiền, công nợ và doanh số

### Ghi một khoản thu

1. Khi báo giá đã được khách chấp nhận và khách **thực tế đưa tiền**, mở **Thanh toán** trong cơ hội, chọn **Thu tiền**.
2. Chọn đúng sale phụ trách **khoản thu**, đúng hạng mục dịch vụ, loại **Đặt cọc** hoặc **Thanh toán**, phương thức và số tiền. Không nhập số vượt phần còn phải thu.
3. Với chuyển khoản/thẻ, nhập ngân hàng hoặc máy POS và mã giao dịch nếu có để thuận tiện đối soát, tránh ghi trùng.
4. Nếu chuyển khoản chưa về, đánh dấu **Tiền chưa về tài khoản, ghi chờ xác nhận**. Thu ngân kiểm tra ở **Chờ xác nhận**, chỉ bấm **Đã nhận tiền** sau khi đối chiếu thực tế; nếu giao dịch không thành, hủy khoản chờ.
5. Nếu phát sinh dịch vụ trong lúc khách làm, sale bổ sung thông tin dịch vụ vào cơ hội/báo giá theo quyền và quy trình duyệt, lễ tân/thu ngân ghi khoản thực thu tương ứng khi khách thanh toán.

**Công nợ khách hàng** hiển thị khoản còn phải thu trên báo giá được chấp nhận. **Doanh số sale** dựa trên các khoản thu thành công, trừ khoản hoàn; khoản chờ xác nhận và giá báo chưa phải doanh số. Hai sale cùng chăm sóc thì ghi tên sale theo từng khoản, không chia phần trăm. Khi khách rời phòng khám, đối chiếu đủ các khoản thu và hạng mục; chức năng phát hành bill/hóa đơn điện tử chưa có trong CRM.

### Hoàn tiền

Quản lý mở giao dịch thu thành công và chọn **Hoàn tiền**, nhập số tiền và phương thức. Tổng hoàn không được vượt khoản thu gốc. Bản ghi hoàn được lưu riêng, không sửa/xóa khoản thu gốc. Quy tắc chi tiết cho trường hợp hủy dịch vụ, thu thiếu/trả sau và cách tính thưởng vẫn cần HANA chốt; xử lý theo quyết định của quản lý, không tự suy diễn từ báo cáo.

## 10. Ca thực hiện và chăm sóc sau ca

### Ca thực hiện

Trong cơ hội, sau khi khách chấp nhận báo giá và có lịch **Thực hiện** phù hợp, chọn **Lên lịch ca** và gắn đúng hạng mục báo giá/lịch hẹn. Bác sĩ mở **Ghi chú y khoa của ca**, điền **Kiểm tra trước ca** trước khi bắt đầu. Khi ca xong, ghi **Kỹ thuật đã thực hiện** và **Hướng dẫn sau ca**, rồi cập nhật hoàn thành. Giờ bắt đầu/kết thúc thực tế được ghi theo trạng thái ca. Ca hoãn/hủy phải cập nhật trạng thái và lịch liên quan, không để ca dự kiến giả như đã thực hiện.

### Mẫu và việc chăm sóc

Quản lý/người được cấp quyền vào **Mẫu chăm sóc**, chọn dịch vụ, **Soạn mẫu chăm sóc**, thêm các mốc (thời điểm, loại liên hệ, vai trò phụ trách, nội dung) và **Duyệt để dùng**. Bản nháp chưa tạo lịch chăm sóc. Khi cần sửa mẫu đã dùng, tạo phiên bản mới; ngừng dùng giữ lịch sử cũ.

Sau khi ca hoàn thành, CRM tạo mốc chăm sóc theo mẫu đã duyệt. Nếu mẫu được duyệt muộn, mở cơ hội và chọn **Tạo lịch chăm sóc** cho ca chưa có việc. Vào **Chăm sóc sau ca** hoặc mục trong cơ hội để **Nhận việc**, liên hệ khách qua kênh ngoài, rồi **Ghi kết quả** gồm phản hồi và hướng xử lý. CRM hiện tạo việc nhắc nội bộ, **chưa tự gửi Zalo/SMS/email**.

Nếu khách báo dấu hiệu bất thường, chọn **Báo bác sĩ** và ghi thông tin cần thiết. Bác sĩ theo dõi cảnh báo, nhận và cập nhật xử lý/đóng theo quyền. Có thể **Ghi đánh giá** sau ca khi khách thực sự phản hồi.

## 11. Danh mục và báo cáo

- **Danh mục dịch vụ:** quản lý thêm/sửa tên, nhóm, giá tham khảo và trạng thái. Chọn **Ngừng dùng** thay vì xóa để giữ dữ liệu báo giá cũ.
- **Nguồn khách:** quản lý các kênh/chiến dịch; ngừng dùng nguồn cũ vẫn giữ lịch sử khách đã ghi.
- **Tổng quan:** số liệu được lọc theo phạm vi truy cập của tài khoản. Đây là bảng vận hành trong ngày, chưa phải bộ KPI/phễu chuyển đổi đã được HANA phê duyệt.
- **Công nợ khách hàng**, **Chờ xác nhận**, **Doanh số sale:** dùng để đối chiếu từng khoản. Nếu số liệu khác giấy ghi tạm, kiểm tra trạng thái chuyển khoản, sale, hạng mục, khoản hoàn và báo giá đang có hiệu lực.

## 12. Tình trạng tính năng và giới hạn hiện tại

| Có thể dùng trong CRM | Chưa có hoặc chưa chốt để vận hành chính thức |
| --- | --- |
| Hồ sơ khách, cơ hội, tương tác, công việc, lịch, khám, báo giá, khoản thu, công nợ, ca, chăm sóc sau ca, danh mục. | Tự đồng bộ tin nhắn Fanpage/Zalo, tự gửi Zalo/SMS/email và tự tương tác hội nhóm/đối thủ. |
| Nhắc việc nội bộ khi hủy/không đến và lịch chăm sóc theo mẫu đã duyệt. | Tự gửi nhắc hẹn/chăm sóc ra ngoài; chưa có nhà cung cấp và mẫu tin được duyệt. |
| Ghi nhận đồng ý, nội dung y khoa cơ bản và ảnh theo lượt khi đã cấu hình kho ảnh. | Bộ phiếu bệnh án/pháp lý chính thức, chữ ký điện tử và nhập ảnh cũ từ Zalo. |
| Theo dõi tiền thực thu và khoản hoàn theo giao dịch. | Bill/hóa đơn điện tử, quy tắc thưởng sale cuối cùng, xuất file theo quyền đã duyệt. |
| Danh mục dịch vụ và nguồn khách. | Kho/hàng tồn kho, thẻ, kế toán tổng hợp; không có trong schema và luồng nội bộ đã chốt. |
| Đăng nhập và phân quyền theo tài khoản có sẵn. | Màn hình quản trị nhân sự/tài khoản, nhập hàng loạt file khách cũ khi chưa nhận dữ liệu mẫu. |

## 13. Xử lý tình huống thường gặp

| Tình huống | Cách kiểm tra |
| --- | --- |
| Không đăng nhập được hoặc không thấy chức năng | Nhờ quản trị viên kiểm tra tài khoản Auth, hồ sơ nhân viên, vai trò và phạm vi dữ liệu. |
| Thêm khách báo trùng | Mở hồ sơ gợi ý và đối chiếu trước; chỉ dùng **Vẫn lưu** cho người khác dùng chung số/email. |
| Không lập/duyệt được báo giá | Kiểm tra đã có lần khám, hạng mục hợp lệ, hạn hiệu lực cụ thể và tài khoản quản lý có quyền duyệt. |
| Không lên được ca hoặc hoàn tất lịch thực hiện | Kiểm tra báo giá đã chấp nhận, lịch thực hiện, bác sĩ, trùng giờ và hồ sơ y khoa/ca liên quan. |
| Tiền chưa xuất hiện trong doanh số | Kiểm tra giao dịch còn **Chờ xác nhận** không, sale/hạng mục được gắn đúng chưa, có khoản hoàn không. |
| Không tải được ảnh | Kiểm tra lịch đã **Đã đến**, đúng vai trò lễ tân, loại/size file và cấu hình kho ảnh backend. |
| Chưa có việc chăm sóc sau ca | Kiểm tra ca đã hoàn thành và dịch vụ có mẫu chăm sóc **đã duyệt**; nếu duyệt muộn dùng **Tạo lịch chăm sóc** trong cơ hội. |

Khi gặp lỗi nghiệp vụ, giữ nguyên màn hình và ghi lại khách/cơ hội, thời điểm, thao tác và nội dung lỗi để nhóm triển khai kiểm tra. Không gửi ảnh, dữ liệu y khoa hoặc mật khẩu qua nhóm chat không được HANA cho phép.
