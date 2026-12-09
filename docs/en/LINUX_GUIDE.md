# QMS Freemium Deployment Guide on Linux 64-bit

> 🌐 **Language / Ngôn ngữ / 语言**: [🇻🇳 Tiếng Việt](../HUONG_DAN_LINUX.md) | **🇬🇧 English** | [🇨🇳 简体中文](../zh/LINUX_GUIDE.md) • [⬅ Home](../../README.en.md)

Supports Ubuntu, Debian, Linux Mint, CentOS, Rocky Linux, and any `x86_64` Linux distribution (statically linked **musl** binary, independent of host GLIBC version).

---

## Method 1 — 1-Command Auto Installer (Recommended)

Open Terminal / SSH and run:
```bash
curl -fsSL https://get.301258.xyz/freemium-linux | sudo bash
```
Or download [CAI_DAT_QMS_LINUX.sh](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_LINUX.sh) and run:
```bash
chmod +x CAI_DAT_QMS_LINUX.sh && sudo ./CAI_DAT_QMS_LINUX.sh
```
The script automatically installs into **`/opt/qms-mini`**, opens Firewall rules (UFW / firewalld) for ports `8008` & `1883`, and creates a `systemd` service (`qms-mini.service`) that starts on boot.

---

## Method 2 — Full Offline Portable Package (`.tar.gz`)

1. Download [**QMS-Freemium-Linux-x64.tar.gz**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Linux-x64.tar.gz).
2. Extract into your home directory and grant execute permissions:
   ```bash
   tar -xzf QMS-Freemium-Linux-x64.tar.gz -C ~
   cd ~/QMS_Mini
   chmod +x qms-mini *.sh
   ```
3. Choose your launch mode:
   - **Test run / Live Terminal logs**:
     ```bash
     ./START_QMS.sh
     ```
   - **Install as `systemd` background daemon & open LAN Firewall**:
     ```bash
     sudo ./SETUP_LINUX.sh
     ```
   - View live logs while running in the background:
     ```bash
     journalctl -u qms-mini -f
     ```

---

## Operation Scripts Included in `~/QMS_Mini/` (or `/opt/qms-mini/`)

> Note: Keep the original `.sh` filenames as packaged in the release archive.

| Script | Function |
| :--- | :--- |
| `./START_QMS.sh` | Run directly in Terminal (port `8008`) |
| `sudo ./SETUP_LINUX.sh` | Register `qms-mini.service` (`systemd`) & open Firewall `8008`/`1883` |
| `./BACKUP_DB.sh` | Hot-backup SQLite (`VACUUM INTO`) into `data/backups/` |
| `./KHOA_CSDL.sh` | Manage SQLCipher encryption key & export/import Recovery Key when migrating servers |
| `./GET_MACHINE_ID.sh` | Print the machine's **UDID** |
| `sudo ./CAI_CHUNG_CHI_QZ_TRAY.sh` | Install trusted certificate `override.crt` for QZ Tray on Linux |
| `sudo ./REMOVE_AUTOSTART.sh` | Stop and remove `systemd` autostart |
| `sudo ./XOA_HE_THONG.sh` | Uninstall system (supports keeping or wiping `data/`) |
