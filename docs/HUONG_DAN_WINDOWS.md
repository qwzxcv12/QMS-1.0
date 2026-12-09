# Hướng dẫn Triển khai QMS Freemium trên Windows (10 / 11 / Server x64)

> 🌐 **Ngôn ngữ / Language / 语言**: **🇻🇳 Tiếng Việt** | [🇬🇧 English](en/WINDOWS_GUIDE.md) | [🇨🇳 简体中文](zh/WINDOWS_GUIDE.md) • [⬅ Trang chủ](../README.md)

## Cách 1 — Cài đặt tự động 1 chạm (Khuyên dùng)

1. Tải tệp [**CAI_DAT_QMS_WINDOWS.bat**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_WINDOWS.bat) (hoặc tải trực tiếp từ [https://get.301258.xyz/?edition=freemium](https://get.301258.xyz/?edition=freemium)).
2. Nhấp đúp mở tệp vừa tải và chọn **Yes** khi Windows hỏi quyền Administrator (UAC).
3. Nếu trình duyệt hiện cảnh báo tệp lạ, bấm **Keep** (Giữ lại); nếu hiện bảng xanh Windows SmartScreen, bấm **More info → Run anyway → Yes**.
4. Hệ thống tự động cài toàn bộ vào **`C:\QMS_Mini\`**, mở cổng Firewall TCP `8008` / `1883`, đăng ký tự khởi động cùng Windows (`QMS_Mini_Appliance`), tạo biểu tượng Desktop và tự mở trang **`http://localhost:8008/admin`**.

Hoặc mở **PowerShell (Run as Administrator)** và chạy 1 lệnh:
```powershell
irm https://get.301258.xyz/freemium-win | iex
```

---

## Cách 2 — Triển khai bằng Gói Portable Offline (Không cần Internet lúc cài)

1. Tải [**QMS-Freemium-Windows-x64.zip**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Windows-x64.zip).
2. Giải nén toàn bộ thư mục **`QMS_Mini`** vào ổ đĩa có quyền ghi như:
   - `C:\QMS_Mini\` hoặc `D:\QMS_Mini\`
   > **Quan trọng**: **Không** giải nén vào `C:\Program Files\` hoặc `C:\Program Files (x86)\` vì Windows chặn quyền ghi cơ sở dữ liệu SQLite tại đó. Giữ nguyên thư mục `static\tts_cache\` nằm cạnh `qms-mini.exe`.
3. Chọn 1 trong 2 chế độ khởi chạy:
   - **Chạy thử / Xem log trực tiếp**: Nhấp đúp **`START_QMS.bat`**.
   - **Chạy ngầm & Tự khởi động cùng Windows + Mở Firewall LAN**: Nhấp chuột phải vào **`SETUP_WINDOWS.bat` → Run as administrator**.

---

## Danh sách các tệp tiện ích đi kèm trong `C:\QMS_Mini\`

| Tệp script | Chức năng |
| :--- | :--- |
| `START_QMS.bat` | Chạy máy chủ trực tiếp trên cửa sổ Console (cổng `8008`) |
| `SETUP_WINDOWS.bat` | Đăng ký chạy ngầm qua Task Scheduler (`QMS_Mini_Appliance`) & mở Firewall TCP `8008` |
| `BACKUP_DB.bat` | Sao lưu nóng cơ sở dữ liệu kể cả khi phần mềm đang hoạt động (`data\backups\`) |
| `KHOA_CSDL.bat` | Kiểm tra khóa mã hóa SQLCipher, xuất Mã khôi phục hoặc gán lại khóa khi chuyển máy |
| `GET_MACHINE_ID.bat` | Hiển thị nhanh mã thiết bị **UDID** để gia hạn Pro |
| `CAI_CHUNG_CHI_QZ_TRAY.bat` | Tự động cài chứng chỉ `override.crt` cho QZ Tray (in nhiệt không hiện hộp thoại hỏi) |
| `REMOVE_AUTOSTART.bat` | Tắt chế độ tự khởi động cùng Windows |
| `XOA_HE_THONG.bat` | Gỡ bỏ nhanh hệ thống (có tùy chọn giữ lại `data\` hoặc xóa sạch) |

---

## Xử lý sự cố thường gặp trên Windows

- **Cổng `8008` bị chiếm dụng**: Tắt ứng dụng khác đang dùng cổng `8008` trước khi chạy `START_QMS.bat`.
- **Copy thư mục `data\` sang máy Windows khác báo lỗi giải mã (`DPAPI / CryptUnprotectData`)**:
  - Trước khi chuyển máy: xuất **Mã khôi phục** bằng `KHOA_CSDL.bat` (hoặc trên Web Admin `/admin/settings`).
  - Trên máy mới: chạy `KHOA_CSDL.bat` → chọn mục `[3] Gan lai khoa CSDL` và nhập Mã khôi phục để mở khóa toàn bộ dữ liệu cũ an toàn.
