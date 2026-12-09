# 5-Minute Quick Start Guide — QMS Freemium

> 🌐 **Language / Ngôn ngữ / 语言**: [🇻🇳 Tiếng Việt](../HUONG_DAN_DUNG_THU_NHANH.md) | **🇬🇧 English** | [🇨🇳 简体中文](../zh/QUICK_START.md) • [⬅ Home](../../README.en.md)

This guide walks you through the full workflow from sample data initialization to queue calling, 3-region voice announcements, mobile virtual queue, and automated Cashier Kiosk payments.

---

## Step 1: Launch & Generate Industry Sample Data (1 minute)

1. Launch `START_QMS.bat` (Windows) or `./START_QMS.sh` (Linux) inside the extracted folder.
2. Open your browser at **`http://localhost:8008/admin`** and sign in:
   - Username: `admin`
   - Password: `admin123`
3. On the **Setup Wizard** screen, choose one of the 4 industry templates to auto-generate Units, Services, Counters, and sample operator accounts:
   - **Hospital / Clinic**
   - **Public Administration Center**
   - **Banking**
   - **Retail / Customer Service**

---

## Step 2: Open the 3 Main Screens for Real-Time Sync (1 minute)

Open 3 browser tabs (or 3 separate devices on the same Wi-Fi/LAN by replacing `localhost` with the server's LAN IP):

1. **Ticket Kiosk Tab**: `http://localhost:8008/kiosk/unit/1`
2. **TV Queue Display Tab**: `http://localhost:8008/display/unit/1`
3. **Audio Hub Tab**: `http://localhost:8008/audio_hub` *(click once anywhere on the page to allow browser audio playback; you can select North / Central / South voice accents)*

---

## Step 3: Issue a Ticket on Kiosk & Test Mobile Virtual Queue (1 minute)

1. On the **Kiosk** tab, tap a service to issue a new queue number.
2. View the displayed ticket (or thermal printout if a printer is attached), which includes a tracking link/QR in the format `http://<IP>:8008/track/<TICKET_CODE>`.
3. Open `/track/<TICKET_CODE>` to experience **Pro Tech Magnets** features (included in the 30-day free trial):
   - **Smart Wait Time Forecast (EWMA)** showing estimated remaining minutes.
   - Tap **Notify me when 2 turns left** (sound + vibration alert on mobile when your turn approaches).
   - Tap **Defer 2 positions** if arriving slightly late (allowed once per ticket).
   - Tap **Cancel Ticket** if the visitor no longer wishes to wait.

---

## Step 4: Call Tickets on the Operator Console (1 minute)

1. Open a new tab to **`http://localhost:8008/operator`** and sign in as an operator or `admin`.
2. Select a Counter to serve, then try the action buttons:
   - **Call Next**: The TV Display tab flashes the newly called number and the Audio Hub (`/audio_hub`) announces the customer invitation.
   - **Recall**: Repeats the announcement if the customer missed their call.
   - **Transfer Counter / Cross-Unit**: Forwards the active customer to another counter or next processing step.

---

## Step 5: Try the Automated Cashier Kiosk (1 minute — Pro Feature)

1. Go to **CMS Admin (`http://localhost:8008/admin`) → Settings (`/admin/settings`)** and configure your Bank BIN, account number, and account holder name for VietQR (or PayPal credentials for USD checkout).
2. Go to **Manage Services** and set a **Price (`price_vnd > 0`)** for a paid service before issuing tickets.
3. Return to the **Kiosk (`/kiosk/unit/1`)** and select the paid service: the Kiosk automatically generates a **dynamic VietQR code with the exact amount and reference code** (supporting both domestic VietQR VND via SePay `SEVQR` and PayPal USD for international users), then issues the ticket automatically as soon as the payment webhook arrives (or when an admin confirms manually in CMS).

---

## Check License Status & Renew Pro

- View your 30-day Pro trial / Lifetime Free status and machine **UDID** at: `http://localhost:8008/activate`.
- To renew or upgrade to unlimited Pro: visit **https://get.301258.xyz/gia-han** or contact Zalo/Phone **`+84 355 828 248`** (`0355.828.248`).
