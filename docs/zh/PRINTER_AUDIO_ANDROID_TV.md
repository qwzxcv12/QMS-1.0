# 热敏打印机（QZ Tray）、语音播报站与 Android TV（`.apk`）指南

> 🌐 **语言 / Language / Ngôn ngữ**: [🇻🇳 Tiếng Việt](../HUONG_DAN_MAY_IN_LOA_ANDROID_TV.md) | [🇬🇧 English](../en/PRINTER_AUDIO_ANDROID_TV.md) | **🇨🇳 简体中文** • [⬅ 返回首页](../../README.zh.md)

## 1. 在自助机与柜台通过 QZ Tray 直接打印热敏小票（无确认弹窗）

终身免费版已完整开放通过 QZ Tray 进行 58mm/80mm ESC/POS 热敏打印的功能。

### 第 1 步：安装 QZ Tray
- 从安装门户 **https://get.301258.xyz**（选项卡 `4. Máy quầy, máy in & loa`）下载 QZ Tray v2.3。

### 第 2 步：安装受信任证书 `override.crt`
- **Windows 系统**（在自助机或柜台电脑上）：
  - 右键点击 `CAI_CHUNG_CHI_QZ_TRAY.bat` → **以管理员身份运行（Run as administrator）**。
  - 若自助机位于局域网内的另一台电脑，请传入服务器 IP：
    ```bat
    CAI_CHUNG_CHI_QZ_TRAY.bat 192.168.1.10
    ```
  - 或以管理员身份运行单行 PowerShell 命令：
    ```powershell
    irm https://get.301258.xyz/qz | iex
    ```
- **Linux 系统**：
  ```bash
  sudo ./CAI_CHUNG_CHI_QZ_TRAY.sh <服务器IP>
  ```
- **手动安装**：将 `static/certs/override.crt`（或从 `http://<服务器IP>:8008/static/certs/override.crt` 下载）复制到 `C:\Program Files\QZ Tray\override.crt`（Windows）或 `/opt/qz-tray/override.crt`（Linux），随后重启 QZ Tray。

---

## 2. 独立 Print Client 与 Audio Client（适用于专用打印机/音箱主机）

如果热敏打印机或大厅功放音箱连接在未打开自助机/语音播报浏览器标签页的另一台电脑上，可在 **https://get.301258.xyz** 的第 `4` 选项卡安装独立的 Print Client 或 Audio Client：
- **Windows（PowerShell 管理员）**：
  - Print Client：`irm https://get.301258.xyz/print-win | iex`
  - Audio Client：`irm https://get.301258.xyz/audio-win | iex`
- **Linux**：
  - Print Client：`curl -fsSL https://get.301258.xyz/print-linux | sudo bash`
  - Audio Client：`curl -fsSL https://get.301258.xyz/audio-linux | sudo bash`

---

## 3. Android TV / Android 盒子 / 平板终端应用（`QMS Terminal .apk`）

将任意 Android TV、机顶盒或平板电脑（Android 7.0+）变为电视叫号显示屏、语音播报站或支持 USB OTG / 局域网 TCP/IP 热敏打印的触摸取号自助机。

1. **下载 APK**：`https://get.301258.xyz/dl/latest/qms-mini.apk`
2. **授予自启动悬浮权限（Android 10+）**：进入 *Android 设置 → 应用 → 特殊应用权限 → 显示在其他应用上层（Display over other apps）*，为 **QMS Terminal** 开启权限。
3. **打开配置面板**：点击右下角 **CẤU HÌNH**（配置）按钮（或按电视遥控器 **Menu / OK** 键），输入**默认 PIN 码 `123456`** *（可在配置面板内自行修改 PIN）*。
4. **按设备角色填写 URL**（注意 QMS Freemium 的默认端口为 `8008`）：
   - **电视叫号显示屏**：`http://<服务器IP>:8008/display/unit/1`（或 `/pd/<单位代码>`）
   - **语音播报站**：`http://<服务器IP>:8008/audio_hub`
   - **触摸取号自助机（支持 USB OTG / 局域网 `9100` 端口打印）**：`http://<服务器IP>:8008/kiosk/unit/1`
   - **柜台叫号终端**：`http://<服务器IP>:8008/operator`
