# Hướng dẫn Dùng thử Nhanh QMS Freemium trong 5 Phút

> 🌐 **Ngôn ngữ / Language / 语言**: **🇻🇳 Tiếng Việt** | [🇬🇧 English](en/QUICK_START.md) | [🇨🇳 简体中文](zh/QUICK_START.md) • [⬅ Trang chủ](../README.md)

Tài liệu này giúp bạn trải nghiệm toàn bộ luồng vận hành từ lúc khởi tạo dữ liệu mẫu đến gọi số, phát loa 3 miền, hàng đợi ảo trên điện thoại và Kiosk Thu ngân VietQR.

---

## Bước 1: Khởi chạy & Tạo dữ liệu mẫu theo ngành (1 phút)

1. Khởi chạy `START_QMS.bat` (Windows) hoặc `./START_QMS.sh` (Linux) trong thư mục đã giải nén.
2. Mở trình duyệt tới **`http://localhost:8008/admin`** và đăng nhập:
   - Tài khoản: `admin`
   - Mật khẩu: `admin123`
3. Tại màn hình **Trình khởi tạo nhanh (Setup Wizard)**, chọn 1 trong 4 mẫu phù hợp để hệ thống tự sinh sẵn Đơn vị, Dịch vụ, Quầy gọi số và tài khoản nhân viên mẫu:
   - **Bệnh viện / Phòng khám**
   - **Trung tâm Hành chính công**
   - **Ngân hàng**
   - **Bán lẻ / Dịch vụ**

---

## Bước 2: Mở 3 màn hình chính để xem đồng bộ Realtime (1 phút)

Mở 3 tab trình duyệt (hoặc 3 thiết bị khác nhau trong cùng mạng Wi-Fi/LAN thay `localhost` bằng IP máy chủ):

1. **Tab Kiosk lấy số**: `http://localhost:8008/kiosk/unit/1`
2. **Tab TV hiển thị gọi số**: `http://localhost:8008/display/unit/1`
3. **Tab Trạm loa phát thanh**: `http://localhost:8008/audio_hub` *(bấm 1 lần vào màn hình để trình duyệt cho phép phát âm thanh, có thể chọn giọng Bắc / Trung / Nam)*

---

## Bước 3: Lấy số trên Kiosk & Thử Hàng đợi ảo trên điện thoại (1 phút)

1. Trên tab **Kiosk**, bấm chọn một dịch vụ để cấp số thứ tự mới.
2. Quan sát phiếu hiển thị (hoặc in ra nếu có máy in nhiệt), trong đó có đường link/QR theo dõi vé dạng `http://<IP>:8008/track/<MÃ_VÉ>`.
3. Mở trang `/track/<MÃ_VÉ>` đó để trải nghiệm các tính năng **Pro Tech Magnets** (được tặng sẵn 30 ngày dùng thử):
   - **Dự báo thời gian chờ thông minh (EWMA)** hiển thị số phút ước tính còn lại.
   - Bấm **Báo tôi khi còn 2 lượt** (chuông + rung trên điện thoại khi sắp tới lượt).
   - Bấm **Hoãn 2 vị trí** nếu khách đến trễ nhẹ (cho phép hoãn tối đa 1 lần cho mỗi vé).
   - Bấm **Hủy số** nếu khách không tiếp tục chờ.

---

## Bước 4: Gọi số trên Bàn nhân viên quầy (1 phút)

1. Mở tab mới tới **`http://localhost:8008/operator`**, đăng nhập bằng tài khoản nhân viên hoặc `admin`.
2. Chọn Quầy muốn phục vụ, sau đó thử các nút thao tác:
   - **Gọi số kế tiếp**: Tab TV tự động nhấp nháy số mới và Tab Trạm loa (`/audio_hub`) phát tiếng mời khách bằng giọng đọc tiếng Việt 3 miền.
   - **Gọi lại (Recall)**: Phát lại thông báo cho khách chưa nghe rõ.
   - **Chuyển quầy / Liên thông**: Chuyển khách vừa tiếp nhận sang quầy hoặc bước xử lý tiếp theo.

---

## Bước 5: Thử Kiosk Thu ngân Tự động VietQR (1 phút — Tính năng Pro)

1. Vào **Quản trị CMS (`http://localhost:8008/admin`) → Cài đặt (`/admin/settings`)**, cấu hình mã ngân hàng (Bank BIN), số tài khoản và tên chủ tài khoản nhận VietQR.
2. Vào **Quản lý Dịch vụ**, nhập **Giá tiền (`price_vnd > 0`)** cho một dịch vụ cần thu phí trước khi cấp số.
3. Quay lại màn hình **Kiosk (`/kiosk/unit/1`)** và chọn dịch vụ có thu phí: Kiosk tự động hiển thị **mã QR VietQR động đúng số tiền và mã tham chiếu** (hỗ trợ cả VietQR VND nội địa qua SePay `SEVQR` và PayPal USD cho khách quốc tế), tự chuyển sang cấp số ngay khi nhận webhook thanh toán (hoặc admin bấm xác nhận thủ công trong CMS).

---

## Kiểm tra trạng thái bản quyền & Gia hạn Pro

- Xem trạng thái dùng thử 30 ngày Pro / bản Miễn phí Trọn đời và mã máy **UDID** tại: `http://localhost:8008/activate`.
- Khi cần gia hạn hoặc nâng cấp lên Pro không giới hạn: truy cập **https://get.301258.xyz/gia-han** hoặc liên hệ Zalo/ĐT **`0355.828.248`**.
