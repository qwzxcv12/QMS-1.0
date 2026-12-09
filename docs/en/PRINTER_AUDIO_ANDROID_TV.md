# Thermal Printer (QZ Tray), Audio Hub & Android TV (`.apk`) Guide

> 🌐 **Language / Ngôn ngữ / 语言**: [🇻🇳 Tiếng Việt](../HUONG_DAN_MAY_IN_LOA_ANDROID_TV.md) | **🇬🇧 English** | [🇨🇳 简体中文](../zh/PRINTER_AUDIO_ANDROID_TV.md) • [⬅ Home](../../README.en.md)

## 1. Direct Thermal Ticket Printing via QZ Tray (No Confirmation Popups)

The Lifetime Free tier includes full 58mm/80mm ESC/POS thermal printing support via QZ Tray.

### Step 1: Install QZ Tray
- Download QZ Tray v2.3 from the install portal **https://get.301258.xyz** (Tab `4. Máy quầy, máy in & loa` / Counter, Printer & Audio).

### Step 2: Install the Trusted Certificate `override.crt`
- **On Windows** (at the Kiosk / Counter PC):
  - Right-click `CAI_CHUNG_CHI_QZ_TRAY.bat` → **Run as administrator**.
  - If the Kiosk is on another PC in the LAN, pass the server IP as an argument:
    ```bat
    CAI_CHUNG_CHI_QZ_TRAY.bat 192.168.1.10
    ```
  - Or run 1 PowerShell Admin command:
    ```powershell
    irm https://get.301258.xyz/qz | iex
    ```
- **On Linux**:
  ```bash
  sudo ./CAI_CHUNG_CHI_QZ_TRAY.sh <SERVER_IP>
  ```
- **Manual**: Copy `static/certs/override.crt` (or download from `http://<SERVER_IP>:8008/static/certs/override.crt`) to `C:\Program Files\QZ Tray\override.crt` (Windows) or `/opt/qz-tray/override.crt` (Linux), then restart QZ Tray.

---

## 2. Standalone Print Client & Audio Client (For Dedicated Counter / Speaker PCs)

If the thermal printer or central PA speakers are attached to a separate PC not running the Kiosk/Audio Hub browser tab, you can install the standalone Print Client or Audio Client from Tab `4` at **https://get.301258.xyz**:
- **Windows (PowerShell Admin)**:
  - Print Client: `irm https://get.301258.xyz/print-win | iex`
  - Audio Client: `irm https://get.301258.xyz/audio-win | iex`
- **Linux**:
  - Print Client: `curl -fsSL https://get.301258.xyz/print-linux | sudo bash`
  - Audio Client: `curl -fsSL https://get.301258.xyz/audio-linux | sudo bash`

---

## 3. Android TV / Android Box / Tablet App (`QMS Terminal .apk`)

Turn any Android TV, Android Box, or tablet (Android 7.0+) into a TV queue display board, audio hub, or touchscreen Kiosk with thermal printing over USB OTG / LAN TCP/IP.

1. **Download APK**: `https://get.301258.xyz/dl/latest/qms-mini.apk`
2. **Grant Auto-Launch Permission (Android 10+)**: Open *Android Settings → Apps → Special app access → Display over other apps* and enable it for **QMS Terminal**.
3. **Open the Configuration Panel**: Tap **CẤU HÌNH** (Configure) at the bottom-right corner (or press **Menu / OK** on the TV remote) and enter the **default PIN `123456`** *(you can change the PIN inside the settings panel)*.
4. **Enter the URL for the device's role** (note that QMS Freemium uses port `8008`):
   - **TV Queue Display Board**: `http://<SERVER_IP>:8008/display/unit/1` (or `/pd/<UNIT_CODE>`)
   - **Audio Hub Station**: `http://<SERVER_IP>:8008/audio_hub`
   - **Touchscreen Kiosk (USB OTG / LAN port `9100` printing)**: `http://<SERVER_IP>:8008/kiosk/unit/1`
   - **Counter Operator Screen**: `http://<SERVER_IP>:8008/operator`
