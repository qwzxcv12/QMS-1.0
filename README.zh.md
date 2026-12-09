# QMS 智能排队叫号系统（`v2.2.1` — Freemium 免费增值版）

> 🌐 **语言 / Language / Ngôn ngữ**: [🇻🇳 Tiếng Việt](README.md) | [🇬🇧 English](README.en.md) | **🇨🇳 简体中文**

**零依赖（Zero-Dependency）**电子排队叫号解决方案，打包为**单个可执行文件**（内置 SQLite 数据库、实时 Web 界面、**越南语 – 英语（`vi` / `en`）**多语言支持、离线越南北/中/南三区语音及国际英语 TTS 语音播报、直接热敏小票打印，无需安装外部数据库）。

**无需等待授权密钥即可立即试用**：
- **终身免费叫号版**：支持 `1` 个单位、最多 `8` 个柜台、`10` 项服务、`2` 块电视显示屏、保留 `7` 天历史记录、QZ Tray ESC/POS 热敏打印及多语言 TTS 语音播报。
- **安装即赠 30 天全功能 Pro 试用**：体验自动收银自助终端（越南本地 **VietQR VND** 含 SePay `SEVQR` VietinBank 及跨境 **PayPal USD**）、手机虚拟排队（EWMA 智能等待时间预测、临近提醒铃、顺延 2 位）、跨单位转诊、预约取号及满意度评价。
- **国际访客友好**：切换至非越南语界面（`en`）时，系统自动隐藏公民身份证（CCCD）扫码/输入项，并将收银结算流程自动切换为 PayPal USD。
- **安全平滑降级**：30 天 Pro 试用期结束后，系统自动降级为终身免费版（8 个柜台仍可正常叫号，不会锁机）。可随时通过 VietQR / PayPal 在线 24/7 升级或续费 Pro：**https://get.301258.xyz/gia-han**。

---

## 1. 下载与快速安装

### 方式 A — 下载离线便携完整包（推荐用于试用或内网服务器）

内置 `v2.2.1`（`build 2026120804`）主程序、**3,300+ 个离线北/中/南三区语音文件**、QZ Tray 证书、全套启动/备份脚本及说明文档：

| 操作系统 | 直接下载（GitHub Release `v2.2.1`） | 快速启动方式 |
| :--- | :--- | :--- |
| **Windows 10 / 11 / Server (64位)** | [**QMS-Freemium-Windows-x64.zip**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Windows-x64.zip) | 解压至 `C:\QMS_Mini\` → 双击运行 `START_QMS.bat` |
| **Linux 64位 (Ubuntu / Debian / CentOS)** | [**QMS-Freemium-Linux-x64.tar.gz**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Linux-x64.tar.gz) | 解压至 `~/QMS_Mini/` → 运行 `./START_QMS.sh` |
| **SHA-256 完整性校验** | [**SHA256SUMS.txt**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/SHA256SUMS.txt) | 运行前核对文件校验值 |

### 方式 B — 一键 / 单命令自动安装（注册为系统服务，自动放行 `:8008` 端口）

- **Windows 64位**：
  - 下载 [CAI_DAT_QMS_WINDOWS.bat](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_WINDOWS.bat)，双击打开并选择 **Yes**。
  - 或以管理员身份打开 **PowerShell (Admin)** 并执行以下单行命令：
    ```powershell
    irm https://get.301258.xyz/freemium-win | iex
    ```
- **Linux 64位**：
  - 下载 [CAI_DAT_QMS_LINUX.sh](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_LINUX.sh) 后执行 `sudo bash CAI_DAT_QMS_LINUX.sh`，或在终端直接运行：
    ```bash
    curl -fsSL https://get.301258.xyz/freemium-linux | sudo bash
    ```
- 在线全版本安装门户：**https://get.301258.xyz/?edition=freemium**

---

## 2. 登录与 5 分钟快速试用

1. 启动服务后，在浏览器中打开 **`http://localhost:8008/admin`**
2. 使用默认管理员账号登录：
   - **账号**：`admin`
   - **密码**：`admin123` *（建议登录后立即在“系统设置 / 个人资料”中修改密码）*
3. 首次打开时，**快速初始化向导（Setup Wizard）**会提示一键生成 **4 大行业场景** 的示例数据：
   - **医院 / 诊所**
   - **政务服务中心**
   - **银行 / 金融网点**
   - **零售 / 服务门店**

### 局域网各终端访问地址（端口 `:8008`）

| 使用角色 | 访问路径 | 说明 |
| :--- | :--- | :--- |
| **CMS 后台管理** | `http://<服务器IP>:8008/admin` | 管理单位、柜台、服务项目、统计报表与系统设置 |
| **柜台员工叫号端** | `http://<服务器IP>:8008/operator` | 呼叫下一位、重呼、转柜台/转服务 |
| **触摸取号自助机** | `http://<服务器IP>:8008/kiosk/unit/1` | 触屏取号、热敏小票打印或扫码支付 |
| **电视叫号显示屏** | `http://<服务器IP>:8008/display/unit/1` | 在 TV / Android 盒子上全屏打开（`F11`） |
| **三区语音播报站** | `http://<服务器IP>:8008/audio_hub` | 通过大厅音箱播报越南北/中/南三区或英语语音 |
| **手机虚拟排队** | 扫描小票二维码（`/track/<票号>`） | 查看预计等待时间、开启到号提醒铃、顺延排队 |
| **授权状态与 UDID** | `http://<服务器IP>:8008/activate` | 查看本机 UDID 标识及 Free / Pro 授权状态 |

---

## 3. 终身免费版与 Pro 专业版对比（赠送 30 天试用）

| 功能项 | 终身免费版（`Free`） | Pro 专业版（`赠送 30 天` / 续费） |
| :--- | :---: | :---: |
| 单位数量（Unit） | 最多 `1` 个单位 | 不限单位数量 |
| 活跃叫号柜台（Counter） | 最多 `8` 个柜台 | 不限柜台数量 |
| 服务项目数量 | 最多 `10` 项服务 | 不限服务数量 |
| 电视叫号显示屏（Display Board） | 最多 `2` 块屏幕 | 不限电视屏幕数量 |
| 报表与统计历史 | 最近 `7` 天 | 全时段留存并支持完整导出 |
| QZ Tray ESC/POS 热敏小票打印 | 完整支持 | 完整支持 |
| 越南三区 TTS 语音播报 | 完整支持 | 完整支持 |
| **自助收银终端（VietQR / PayPal）** | 30 天试用后锁定 | **完整解锁（自动 Webhook 回调）** |
| **虚拟排队：EWMA 预测、到号铃、顺延 2 位** | 基础功能 | **`/track` 页面完整解锁** |
| **跨单位转诊、预约、满意度评价、文档** | 30 天试用后锁定 | **100% 完整解锁** |

> 如需 24/7 通过 **VietQR / PayPal** 升级或续费 Pro，只需在 `http://localhost:8008/activate` 复制机器 **UDID**，然后访问 **https://get.301258.xyz/gia-han**。

---

## 4. 部署架构

```mermaid
flowchart LR
    M["QMS 服务器 (:8008)<br/>Windows / Linux"] --> K["取号自助机 + VietQR<br/>/kiosk/unit/1"]
    M --> Q["柜台员工叫号端<br/>/operator"]
    M --> TV["电视叫号显示屏<br/>/display/unit/1"]
    M --> A["三区语音播报站<br/>/audio_hub"]
    K --> P["访客扫码追踪排队<br/>/track/&lt;hash&gt;"]
```

---

## 5. 详细操作文档

- [5 分钟快速试用指南](docs/zh/QUICK_START.md)
- [Windows 部署指南（10 / 11 / Server x64）](docs/zh/WINDOWS_GUIDE.md)
- [Linux 64 位部署指南（Ubuntu / Debian / ...）](docs/zh/LINUX_GUIDE.md)
- [热敏打印机（QZ Tray）、语音播报站与 Android TV（`.apk`）指南](docs/zh/PRINTER_AUDIO_ANDROID_TV.md)

---

## 6. 技术支持

- **Zalo / 电话**：`+84 355 828 248`（`0355.828.248`）
- **在线安装门户与 Pro 续费**：https://get.301258.xyz/?edition=freemium &bull; https://get.301258.xyz/gia-han
