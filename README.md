# Hệ thống Xếp hàng & Gọi số Thông minh QMS (`v2.2.1` — Freemium)

> 🌐 **Ngôn ngữ / Language / 语言**: **🇻🇳 Tiếng Việt** | [🇬🇧 English](README.en.md) | [🇨🇳 简体中文](README.zh.md)

Giải pháp xếp hàng điện tử **Zero-Dependency** đóng gói trong **1 tệp thực thi duy nhất** (SQLite tích hợp, giao diện Web realtime, đa ngôn ngữ **Việt – Anh (`vi` / `en`)**, tự phát âm thanh tiếng Việt 3 miền Bắc/Trung/Nam & tiếng Anh quốc tế, in phiếu nhiệt trực tiếp không cần cài CSDL ngoài).

**Dùng thử ngay không cần chờ cấp key**:
- **Miễn phí Gọi số Trọn đời**: `1` Đơn vị, tối đa `8` Quầy, `10` Dịch vụ, `2` Bảng TV hiển thị, lịch sử `7` ngày, in nhiệt QZ Tray ESC/POS và giọng đọc TTS đa ngôn ngữ.
- **Tặng sẵn 30 ngày Full Pro** ngay khi cài đặt: trải nghiệm toàn bộ Kiosk Thu ngân tự động (**VietQR VND** nội địa gồm SePay `SEVQR` VietinBank & **PayPal USD** xuyên biên giới), Hàng đợi ảo di động (dự báo thời gian chờ EWMA, chuông báo trước lượt, hoãn 2 vị trí), Liên thông Đa đơn vị, Đặt lịch hẹn & Khảo sát hài lòng.
- **Thân thiện khách Quốc tế**: Khi chọn ngôn ngữ khác tiếng Việt (`en`), hệ thống tự động ẩn quét/nhập CCCD và chuyển luồng thanh toán sang PayPal USD.
- **Hạ cánh an toàn**: Sau 30 ngày dùng thử Pro, hệ thống tự chuyển về bản Miễn phí Trọn đời (8 quầy vẫn gọi số bình thường, không khóa máy). Nâng cấp/gia hạn Pro tự động 24/7 qua VietQR / PayPal tại **https://get.301258.xyz/gia-han**.

---

## 1. Tải về & Cài đặt ngay

### Cách A — Tải gói Portable Offline Đầy đủ (Khuyên dùng khi cài thử hoặc máy nội bộ)

Bao gồm sẵn chương trình `v2.2.1` (`build 2026120804`), hơn **3.300 tệp âm thanh 3 miền Bắc/Trung/Nam offline**, chứng chỉ QZ Tray, toàn bộ script khởi chạy/sao lưu và hướng dẫn sử dụng:

| Hệ điều hành | Tải trực tiếp (GitHub Release `v2.2.1`) | Cách khởi chạy nhanh |
| :--- | :--- | :--- |
| **Windows 10 / 11 / Server (64-bit)** | [**QMS-Freemium-Windows-x64.zip**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Windows-x64.zip) | Giải nén vào `C:\QMS_Mini\` → Nhấp đúp `START_QMS.bat` |
| **Linux 64-bit (Ubuntu / Debian / CentOS)** | [**QMS-Freemium-Linux-x64.tar.gz**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Linux-x64.tar.gz) | Giải nén vào `~/QMS_Mini/` → Chạy `./START_QMS.sh` |
| **Kiểm tra toàn vẹn SHA-256** | [**SHA256SUMS.txt**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/SHA256SUMS.txt) | Đối chiếu checksum trước khi chạy |

### Cách B — Cài đặt Tự động 1 Chạm / 1 Lệnh (Cài làm dịch vụ hệ thống, tự mở cổng `:8008`)

- **Windows 64-bit**:
  - Tải tệp [CAI_DAT_QMS_WINDOWS.bat](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_WINDOWS.bat), nhấp đúp mở và chọn **Yes**.
  - Hoặc mở **PowerShell (Admin)** chạy 1 lệnh:
    ```powershell
    irm https://get.301258.xyz/freemium-win | iex
    ```
- **Linux 64-bit**:
  - Tải tệp [CAI_DAT_QMS_LINUX.sh](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_LINUX.sh) rồi chạy `sudo bash CAI_DAT_QMS_LINUX.sh`, hoặc chạy trực tiếp 1 lệnh trong Terminal:
    ```bash
    curl -fsSL https://get.301258.xyz/freemium-linux | sudo bash
    ```
- Trang cài đặt trực tuyến đầy đủ các phiên bản: **https://get.301258.xyz/?edition=freemium**

---

## 2. Đăng nhập & Dùng thử trong 5 phút

1. Sau khi khởi chạy, mở trình duyệt tại **`http://localhost:8008/admin`**
2. Đăng nhập bằng tài khoản mặc định:
   - **Tài khoản**: `admin`
   - **Mật khẩu**: `admin123` *(khuyến nghị đổi mật khẩu ngay trong phần Cài đặt / Hồ sơ)*
3. Ngay lần đầu mở, **Trình khởi tạo nhanh (Setup Wizard)** sẽ gợi ý tạo sẵn dữ liệu mẫu cho **4 mô hình ngành**:
   - **Bệnh viện / Phòng khám**
   - **Trung tâm Hành chính công**
   - **Ngân hàng / Giao dịch**
   - **Bán lẻ / Dịch vụ**

### Địa chỉ các màn hình trong mạng LAN (Cổng `:8008`)

| Vai trò sử dụng | Đường dẫn truy cập | Ghi chú |
| :--- | :--- | :--- |
| **Quản trị CMS** | `http://<IP_MAY_CHU>:8008/admin` | Quản lý đơn vị, quầy, dịch vụ, báo cáo, cài đặt |
| **Bàn gọi số Nhân viên Quầy** | `http://<IP_MAY_CHU>:8008/operator` | Gọi số kế tiếp, gọi lại, chuyển quầy/dịch vụ |
| **Kiosk Cảm ứng Lấy số** | `http://<IP_MAY_CHU>:8008/kiosk/unit/1` | Chạm màn hình lấy số, in nhiệt hoặc thanh toán QR |
| **Màn hình TV Hiển thị Gọi số** | `http://<IP_MAY_CHU>:8008/display/unit/1` | Mở trên TV / Android Box toàn màn hình (`F11`) |
| **Trạm Loa Phát thanh 3 Miền** | `http://<IP_MAY_CHU>:8008/audio_hub` | Phát giọng đọc Bắc / Trung / Nam qua loa trung tâm |
| **Hàng đợi ảo Di động** | Quét QR trên phiếu (`/track/<MÃ_VÉ>`) | Khách xem dự báo chờ, đặt chuông báo lượt, hoãn lượt |
| **Thông tin Bản quyền & UDID** | `http://<IP_MAY_CHU>:8008/activate` | Xem mã máy UDID và trạng thái gói Free / Pro |

---

## 3. So sánh Gói Miễn phí Trọn đời & Gói Pro (Tặng 30 ngày dùng thử)

| Tính năng | Gói Miễn phí Trọn đời (`Free`) | Gói Pro (`Tặng 30 ngày` / Gia hạn) |
| :--- | :---: | :---: |
| Số lượng Đơn vị (Unit) | Tối đa `1` Đơn vị | Không giới hạn Đơn vị |
| Số lượng Quầy gọi số (Counter) | Tối đa `8` Quầy hoạt động | Không giới hạn số Quầy |
| Số lượng Dịch vụ | Tối đa `10` Dịch vụ | Không giới hạn Dịch vụ |
| Bảng TV Hiển thị (Display Board) | Tối đa `2` Bảng | Không giới hạn số Bảng TV |
| Lịch sử Báo cáo & Thống kê | `7` ngày gần nhất | Toàn thời gian & xuất đầy đủ |
| In phiếu nhiệt QZ Tray ESC/POS | Có đầy đủ | Có đầy đủ |
| Phát thanh giọng đọc TTS 3 miền | Có đầy đủ | Có đầy đủ |
| **Kiosk Thu ngân Tự động VietQR** | Bị khóa sau 30 ngày thử | **Mở khóa đầy đủ (Webhook tự động)** |
| **Hàng đợi ảo: Dự báo EWMA, Chuông báo, Hoãn 2 lượt** | Cơ bản | **Mở khóa đầy đủ trên `/track`** |
| **Liên thông Đa đơn vị, Lịch hẹn, Khảo sát, Tài liệu** | Bị khóa sau 30 ngày thử | **Mở khóa 100%** |

> Để nâng cấp hoặc gia hạn Pro tự động 24/7 qua **VietQR**, chỉ cần sao chép mã **UDID** tại `http://localhost:8008/activate` và truy cập **https://get.301258.xyz/gia-han**.

---

## 4. Kiến trúc triển khai

```mermaid
flowchart LR
    M["Máy chủ QMS (:8008)\nWindows / Linux"] --> K["Kiosk Lấy số + VietQR\n/kiosk/unit/1"]
    M --> Q["Bàn Quầy Nhân viên\n/operator"]
    M --> TV["Màn hình TV Gọi số\n/display/unit/1"]
    M --> A["Trạm Loa 3 Miền\n/audio_hub"]
    K --> P["Khách hàng quét QR\n/track/<hash>"]
```

---

## 5. Bộ Tài liệu Hướng dẫn Chi tiết

- [Hướng dẫn Dùng thử Nhanh trong 5 Phút](docs/HUONG_DAN_DUNG_THU_NHANH.md)
- [Hướng dẫn Triển khai trên Windows (10 / 11 / Server x64)](docs/HUONG_DAN_WINDOWS.md)
- [Hướng dẫn Triển khai trên Linux 64-bit (Ubuntu / Debian / ...)](docs/HUONG_DAN_LINUX.md)
- [Hướng dẫn Máy in nhiệt QZ Tray, Loa Phát thanh & Android TV (.apk)](docs/HUONG_DAN_MAY_IN_LOA_ANDROID_TV.md)

---

## 6. Hỗ trợ kỹ thuật

- **Zalo / Điện thoại**: `0355.828.248`
- **Cổng cài đặt & Gia hạn Pro**: https://get.301258.xyz/?edition=freemium &bull; https://get.301258.xyz/gia-han
