# QMS Freemium Deployment Guide on Windows (10 / 11 / Server x64)

> 🌐 **Language / Ngôn ngữ / 语言**: [🇻🇳 Tiếng Việt](../HUONG_DAN_WINDOWS.md) | **🇬🇧 English** | [🇨🇳 简体中文](../zh/WINDOWS_GUIDE.md) • [⬅ Home](../../README.en.md)

## Method 1 — 1-Click Auto Installer (Recommended)

1. Download [**CAI_DAT_QMS_WINDOWS.bat**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_WINDOWS.bat) (or download directly from [https://get.301258.xyz/?edition=freemium](https://get.301258.xyz/?edition=freemium)).
2. Double-click the downloaded file and select **Yes** when Windows prompts for Administrator privileges (UAC).
3. If your browser warns about an unrecognized file, click **Keep**; if Windows SmartScreen appears, click **More info → Run anyway → Yes**.
4. The installer automatically sets up everything in **`C:\QMS_Mini\`**, opens Firewall TCP ports `8008` / `1883`, registers auto-start with Windows (`QMS_Mini_Appliance`), creates a Desktop shortcut, and opens **`http://localhost:8008/admin`**.

Or open **PowerShell (Run as Administrator)** and run 1 command:
```powershell
irm https://get.301258.xyz/freemium-win | iex
```

---

## Method 2 — Full Offline Portable Package (No Internet needed during setup)

1. Download [**QMS-Freemium-Windows-x64.zip**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Windows-x64.zip).
2. Extract the entire **`QMS_Mini`** folder to a writable drive such as:
   - `C:\QMS_Mini\` or `D:\QMS_Mini\`
   > **Important**: **Do not** extract into `C:\Program Files\` or `C:\Program Files (x86)\` because Windows blocks SQLite database write permissions there. Keep the `static\tts_cache\` folder next to `qms-mini.exe`.
3. Choose 1 of 2 launch modes:
   - **Test run / Live console logs**: Double-click **`START_QMS.bat`**.
   - **Background service + Windows auto-start + LAN Firewall**: Right-click **`SETUP_WINDOWS.bat` → Run as administrator**.

---

## Utility Scripts Included in `C:\QMS_Mini\`

> Note: Keep the original `.bat` filenames as packaged in the release archive.

| Script File | Function |
| :--- | :--- |
| `START_QMS.bat` | Run the server directly in a Console window (port `8008`) |
| `SETUP_WINDOWS.bat` | Register background auto-start via Task Scheduler (`QMS_Mini_Appliance`) & open Firewall TCP `8008` |
| `BACKUP_DB.bat` | Hot-backup the SQLite database while running (`data\backups\`) |
| `KHOA_CSDL.bat` | Check SQLCipher encryption key, export Recovery Key, or re-bind key when migrating machines |
| `GET_MACHINE_ID.bat` | Quickly display machine **UDID** for Pro renewal |
| `CAI_CHUNG_CHI_QZ_TRAY.bat` | Auto-install `override.crt` certificate for QZ Tray (silent thermal printing without confirmation popups) |
| `REMOVE_AUTOSTART.bat` | Disable Windows auto-start |
| `XOA_HE_THONG.bat` | Uninstall the system (with option to keep or delete `data\`) |

---

## Common Windows Troubleshooting

- **Port `8008` already in use**: Stop the conflicting application using port `8008` before launching `START_QMS.bat`.
- **Copying `data\` to another Windows PC reports decryption error (`DPAPI / CryptUnprotectData`)**:
  - Before migrating: export the **Recovery Key** using `KHOA_CSDL.bat` (or from Web Admin `/admin/settings`).
  - On the new machine: run `KHOA_CSDL.bat` → choose option `[3] Gan lai khoa CSDL` and enter your Recovery Key to safely unlock your existing database.
