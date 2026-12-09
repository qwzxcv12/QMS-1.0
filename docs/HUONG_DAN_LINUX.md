# Hướng dẫn Triển khai QMS Freemium trên Linux 64-bit

> 🌐 **Ngôn ngữ / Language / 语言**: **🇻🇳 Tiếng Việt** | [🇬🇧 English](en/LINUX_GUIDE.md) | [🇨🇳 简体中文](zh/LINUX_GUIDE.md) • [⬅ Trang chủ](../README.md)

Hỗ trợ Ubuntu, Debian, Linux Mint, CentOS, Rocky Linux và mọi bản phân phối Linux `x86_64` (binary biên dịch tĩnh **musl**, không phụ thuộc phiên bản GLIBC của hệ điều hành).

---

## Cách 1 — Cài đặt tự động 1 lệnh (Khuyên dùng)

Mở Terminal / SSH và chạy:
```bash
curl -fsSL https://get.301258.xyz/freemium-linux | sudo bash
```
Hoặc tải [CAI_DAT_QMS_LINUX.sh](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_LINUX.sh) rồi chạy:
```bash
chmod +x CAI_DAT_QMS_LINUX.sh && sudo ./CAI_DAT_QMS_LINUX.sh
```
Script tự động cài vào **`/opt/qms-mini`**, mở Firewall (UFW / firewalld) cho cổng `8008` & `1883`, tạo dịch vụ `systemd` (`qms-mini.service`) tự khởi động cùng máy.

---

## Cách 2 — Triển khai bằng Gói Portable Offline (`.tar.gz`)

1. Tải [**QMS-Freemium-Linux-x64.tar.gz**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Linux-x64.tar.gz).
2. Giải nén vào thư mục người dùng và cấp quyền thực thi:
   ```bash
   tar -xzf QMS-Freemium-Linux-x64.tar.gz -C ~
   cd ~/QMS_Mini
   chmod +x qms-mini *.sh
   ```
3. Chọn chế độ khởi chạy:
   - **Chạy thử / Xem log trực tiếp**:
     ```bash
     ./START_QMS.sh
     ```
   - **Cài đặt chạy ngầm (`systemd`) & Mở Firewall LAN**:
     ```bash
     sudo ./SETUP_LINUX.sh
     ```
   - Xem nhật ký hệ thống khi đang chạy ngầm:
     ```bash
     journalctl -u qms-mini -f
     ```

---

## Danh sách các script vận hành trong `~/QMS_Mini/` (hoặc `/opt/qms-mini/`)

| Script | Chức năng |
| :--- | :--- |
| `./START_QMS.sh` | Chạy trực tiếp trên Terminal (cổng `8008`) |
| `sudo ./SETUP_LINUX.sh` | Đăng ký dịch vụ `qms-mini.service` (`systemd`) & mở Firewall `8008`/`1883` |
| `./BACKUP_DB.sh` | Sao lưu nóng SQLite (`VACUUM INTO`) vào `data/backups/` |
| `./KHOA_CSDL.sh` | Quản lý khóa mã hóa SQLCipher & xuất/nhập Mã khôi phục khi chuyển máy |
| `./GET_MACHINE_ID.sh` | In mã thiết bị **UDID** của máy |
| `sudo ./CAI_CHUNG_CHI_QZ_TRAY.sh` | Cài chứng chỉ tin cậy `override.crt` cho QZ Tray trên Linux |
| `sudo ./REMOVE_AUTOSTART.sh` | Dừng và gỡ tự khởi động `systemd` |
| `sudo ./XOA_HE_THONG.sh` | Gỡ cài đặt hệ thống (hỗ trợ giữ lại hoặc xóa sạch `data/`) |
