# Hướng dẫn Máy in nhiệt (QZ Tray), Loa Phát thanh & Android TV (`.apk`)

> 🌐 **Ngôn ngữ / Language / 语言**: **🇻🇳 Tiếng Việt** | [🇬🇧 English](en/PRINTER_AUDIO_ANDROID_TV.md) | [🇨🇳 简体中文](zh/PRINTER_AUDIO_ANDROID_TV.md) • [⬅ Trang chủ](../README.md)

## 1. In phiếu nhiệt trực tiếp tại Kiosk & Quầy qua QZ Tray (Không hiện hộp thoại hỏi)

Gói Miễn phí Trọn đời mở đầy đủ chức năng in nhiệt ESC/POS 58mm/80mm qua QZ Tray.

### Bước 1: Cài đặt QZ Tray
- Tải QZ Tray v2.3 từ cổng cài đặt **https://get.301258.xyz** (Tab `4. Máy quầy, máy in & loa`).

### Bước 2: Cài chứng chỉ tin cậy `override.crt`
- **Trên Windows** (tại máy Kiosk / máy quầy):
  - Nhấp chuột phải vào `CAI_CHUNG_CHI_QZ_TRAY.bat` → **Run as administrator**.
  - Nếu máy Kiosk đặt riêng trong mạng LAN, truyền thêm IP máy chủ:
    ```bat
    CAI_CHUNG_CHI_QZ_TRAY.bat 192.168.1.10
    ```
  - Hoặc chạy 1 lệnh PowerShell Admin:
    ```powershell
    irm https://get.301258.xyz/qz | iex
    ```
- **Trên Linux**:
  ```bash
  sudo ./CAI_CHUNG_CHI_QZ_TRAY.sh <IP_MAY_CHU>
  ```
- **Thủ công**: Copy tệp `static/certs/override.crt` (hoặc tải từ `http://<IP_MAY_CHU>:8008/static/certs/override.crt`) vào `C:\Program Files\QZ Tray\override.crt` (Windows) hoặc `/opt/qz-tray/override.crt` (Linux), sau đó khởi động lại QZ Tray.

---

## 2. Print Client & Audio Client rời (Cho máy quầy / máy gắn loa riêng)

Nếu máy in nhiệt hoặc dàn loa gắn ở máy tính khác không dùng trình duyệt Kiosk/Audio Hub, bạn có thể cài Print Client hoặc Audio Client độc lập tại Tab `4. Máy quầy, máy in & loa` trên **https://get.301258.xyz**:
- **Windows (PowerShell Admin)**:
  - Print Client: `irm https://get.301258.xyz/print-win | iex`
  - Audio Client: `irm https://get.301258.xyz/audio-win | iex`
- **Linux**:
  - Print Client: `curl -fsSL https://get.301258.xyz/print-linux | sudo bash`
  - Audio Client: `curl -fsSL https://get.301258.xyz/audio-linux | sudo bash`

---

## 3. Ứng dụng Android TV / Android Box / Tablet (`QMS Terminal .apk`)

Biến Android TV, Android Box hoặc máy tính bảng (Android 7.0+) thành màn hình TV hiển thị gọi số, trạm loa phát thanh hoặc Kiosk cảm ứng in nhiệt qua USB OTG / LAN TCP/IP.

1. **Tải APK**: `https://get.301258.xyz/dl/latest/qms-mini.apk`
2. **Cấp quyền tự khởi chạy (Android 10+)**: Vào *Cài đặt Android → Ứng dụng → Truy cập đặc biệt → Hiển thị trên ứng dụng khác (Display over other apps)* và bật cho **QMS Terminal**.
3. **Mở bảng CẤU HÌNH**: Chạm nút **CẤU HÌNH** ở góc dưới bên phải (hoặc bấm phím **Menu / OK** trên remote TV) và nhập **mã PIN mặc định `123456`** *(có thể đổi PIN ngay trong bảng cấu hình)*.
4. **Điền URL theo vai trò của thiết bị** (lưu ý cổng của QMS Freemium là `8008`):
   - **Màn hình TV gọi số**: `http://<IP_MAY_CHU>:8008/display/unit/1` (hoặc `/pd/<MÃ_ĐƠN_VỊ>`)
   - **Trạm loa phát thanh**: `http://<IP_MAY_CHU>:8008/audio_hub`
   - **Kiosk cảm ứng (in USB OTG / LAN cổng `9100`)**: `http://<IP_MAY_CHU>:8008/kiosk/unit/1`
   - **Màn hình Quầy gọi số**: `http://<IP_MAY_CHU>:8008/operator`
