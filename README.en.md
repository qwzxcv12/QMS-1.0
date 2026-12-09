# QMS Smart Queue Management & Calling System (`v2.2.1` — Freemium)

> 🌐 **Language / Ngôn ngữ / 语言**: [🇻🇳 Tiếng Việt](README.md) | **🇬🇧 English** | [🇨🇳 简体中文](README.zh.md)

A **Zero-Dependency** electronic queue management solution packaged in a **single executable binary** (embedded SQLite database, real-time Web UI, **Vietnamese – English (`vi` / `en`)** multilingual support, offline Vietnamese 3-region North/Central/South & international English TTS voice announcements, and direct thermal ticket printing without external database installation).

**Try immediately without waiting for a license key**:
- **Lifetime Free Queue Calling**: `1` Unit, up to `8` Counters, `10` Services, `2` TV Display Boards, `7`-day report history, QZ Tray ESC/POS thermal printing, and multilingual TTS voice announcements.
- **30-Day Full Pro Trial Included** out of the box: experience the automated Cashier Kiosk (domestic **VietQR VND** including SePay `SEVQR` VietinBank & cross-border **PayPal USD**), Mobile Virtual Queue (EWMA wait-time forecasting, turn-alert bell, 2-position defer), Cross-Unit Transfers, Appointments & Satisfaction Surveys.
- **International Visitor Friendly**: When switching to a non-Vietnamese language (`en`), the system automatically hides National ID (CCCD) scanning/input and routes payment checkout to PayPal USD.
- **Safe Graceful Downgrade**: After the 30-day Pro trial, the system automatically reverts to the Lifetime Free edition (8 counters continue calling numbers normally without locking your machine). Upgrade or renew Pro 24/7 via VietQR / PayPal at **https://get.301258.xyz/gia-han**.

---

## 1. Download & Quick Installation

### Method A — Full Offline Portable Package (Recommended for evaluation or air-gapped LAN servers)

Includes the `v2.2.1` (`build 2026120804`) executable, over **3,300 offline 3-region North/Central/South audio files**, QZ Tray certificates, startup/backup scripts, and documentation:

| Operating System | Direct Download (GitHub Release `v2.2.1`) | Quick Start |
| :--- | :--- | :--- |
| **Windows 10 / 11 / Server (64-bit)** | [**QMS-Freemium-Windows-x64.zip**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Windows-x64.zip) | Extract to `C:\QMS_Mini\` → Double-click `START_QMS.bat` |
| **Linux 64-bit (Ubuntu / Debian / CentOS)** | [**QMS-Freemium-Linux-x64.tar.gz**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Linux-x64.tar.gz) | Extract to `~/QMS_Mini/` → Run `./START_QMS.sh` |
| **SHA-256 Integrity Verification** | [**SHA256SUMS.txt**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/SHA256SUMS.txt) | Verify checksum before running |

### Method B — 1-Click / 1-Command Auto Installer (Installs as system service, auto-opens port `:8008`)

- **Windows 64-bit**:
  - Download [CAI_DAT_QMS_WINDOWS.bat](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_WINDOWS.bat), double-click to run, and select **Yes**.
  - Or open **PowerShell (Admin)** and run 1 command:
    ```powershell
    irm https://get.301258.xyz/freemium-win | iex
    ```
- **Linux 64-bit**:
  - Download [CAI_DAT_QMS_LINUX.sh](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_LINUX.sh) and run `sudo bash CAI_DAT_QMS_LINUX.sh`, or run 1 command directly in Terminal:
    ```bash
    curl -fsSL https://get.301258.xyz/freemium-linux | sudo bash
    ```
- Full online installation portal for all editions: **https://get.301258.xyz/?edition=freemium**

---

## 2. Sign In & Try in 5 Minutes

1. After starting the server, open your browser at **`http://localhost:8008/admin`**
2. Sign in with the default credentials:
   - **Username**: `admin`
   - **Password**: `admin123` *(recommended to change immediately under Settings / Profile)*
3. On first launch, the **Setup Wizard** offers instant sample data presets for **4 industry models**:
   - **Hospital / Clinic**
   - **Public Administration Center**
   - **Banking / Financial Services**
   - **Retail / Customer Service**

### LAN Screen Endpoints (Port `:8008`)

| Role | Access URL | Notes |
| :--- | :--- | :--- |
| **CMS Admin Portal** | `http://<SERVER_IP>:8008/admin` | Manage units, counters, services, reports, settings |
| **Counter Operator Console** | `http://<SERVER_IP>:8008/operator` | Call next ticket, recall, transfer counter/service |
| **Touchscreen Ticket Kiosk** | `http://<SERVER_IP>:8008/kiosk/unit/1` | Touch to issue ticket, thermal print, or QR payment |
| **TV Queue Display Board** | `http://<SERVER_IP>:8008/display/unit/1` | Open fullscreen (`F11`) on TV / Android Box |
| **3-Region Audio Hub** | `http://<SERVER_IP>:8008/audio_hub` | Play North / Central / South TTS announcements on central speakers |
| **Mobile Virtual Queue** | Scan QR on ticket (`/track/<TICKET_CODE>`) | View wait forecast, set turn alert bell, defer turn |
| **License & UDID Status** | `http://<SERVER_IP>:8008/activate` | View machine UDID and Free / Pro tier status |

---

## 3. Lifetime Free vs. Pro Plan (30-Day Free Trial Included)

| Feature | Lifetime Free (`Free`) | Pro Plan (`30-Day Trial` / Renewal) |
| :--- | :---: | :---: |
| Units | Up to `1` Unit | Unlimited Units |
| Active Counters | Up to `8` Counters | Unlimited Counters |
| Services | Up to `10` Services | Unlimited Services |
| TV Display Boards | Up to `2` Boards | Unlimited TV Boards |
| Reports & Analytics History | Last `7` days | Full history & full export |
| QZ Tray ESC/POS Thermal Printing | Fully included | Fully included |
| 3-Region TTS Voice Announcements | Fully included | Fully included |
| **Automated Cashier Kiosk (VietQR / PayPal)** | Locked after 30-day trial | **Fully unlocked (Auto Webhook)** |
| **Virtual Queue: EWMA Forecast, Turn Bell, 2-Step Defer** | Basic | **Fully unlocked on `/track`** |
| **Cross-Unit Transfer, Appointments, Surveys, Docs** | Locked after 30-day trial | **100% unlocked** |

> To upgrade or renew Pro 24/7 via **VietQR / PayPal**, copy your **UDID** at `http://localhost:8008/activate` and visit **https://get.301258.xyz/gia-han**.

---

## 4. Deployment Architecture

```mermaid
flowchart LR
    M["QMS Server (:8008)<br/>Windows / Linux"] --> K["Ticket Kiosk + VietQR<br/>/kiosk/unit/1"]
    M --> Q["Operator Console<br/>/operator"]
    M --> TV["TV Display Board<br/>/display/unit/1"]
    M --> A["3-Region Audio Hub<br/>/audio_hub"]
    K --> P["Visitor scans QR<br/>/track/&lt;hash&gt;"]
```

---

## 5. Detailed Documentation

- [5-Minute Quick Start Guide](docs/en/QUICK_START.md)
- [Windows Deployment Guide (10 / 11 / Server x64)](docs/en/WINDOWS_GUIDE.md)
- [Linux 64-bit Deployment Guide (Ubuntu / Debian / ...)](docs/en/LINUX_GUIDE.md)
- [Thermal Printer (QZ Tray), Audio Hub & Android TV (.apk) Guide](docs/en/PRINTER_AUDIO_ANDROID_TV.md)

---

## 6. Technical Support

- **Zalo / Phone**: `+84 355 828 248` (`0355.828.248`)
- **Install Portal & Pro Renewal**: https://get.301258.xyz/?edition=freemium &bull; https://get.301258.xyz/gia-han
