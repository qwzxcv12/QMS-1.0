# QMS Freemium Windows 部署指南（10 / 11 / Server x64）

> 🌐 **语言 / Language / Ngôn ngữ**: [🇻🇳 Tiếng Việt](../HUONG_DAN_WINDOWS.md) | [🇬🇧 English](../en/WINDOWS_GUIDE.md) | **🇨🇳 简体中文** • [⬅ 返回首页](../../README.zh.md)

## 方式 1 — 一键自动安装（推荐）

1. 下载 [**CAI_DAT_QMS_WINDOWS.bat**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_WINDOWS.bat)（或直接从 [https://get.301258.xyz/?edition=freemium](https://get.301258.xyz/?edition=freemium) 下载）。
2. 双击运行下载的批处理文件，在 Windows 弹出管理员权限提示（UAC）时选择 **Yes**。
3. 若浏览器提示未知文件风险，请选择 **Keep（保留）**；若弹出 Windows SmartScreen 蓝屏拦截，请点击 **More info（更多信息）→ Run anyway（仍要运行）→ Yes**。
4. 安装程序将自动部署全套文件至 **`C:\QMS_Mini\`**，放行防火墙 TCP `8008` / `1883` 端口，注册开机自启任务（`QMS_Mini_Appliance`），创建桌面快捷方式并自动打开 **`http://localhost:8008/admin`**。

或者以**管理员身份运行 PowerShell**，直接执行以下单行命令：
```powershell
irm https://get.301258.xyz/freemium-win | iex
```

---

## 方式 2 — 离线便携完整包部署（安装过程无需联网）

1. 下载 [**QMS-Freemium-Windows-x64.zip**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Windows-x64.zip)。
2. 将整个 **`QMS_Mini`** 文件夹解压至拥有写入权限的磁盘目录，例如：
   - `C:\QMS_Mini\` 或 `D:\QMS_Mini\`
   > **重要提示**：**切勿**解压至 `C:\Program Files\` 或 `C:\Program Files (x86)\`，因为 Windows 会阻止程序在该目录写入 SQLite 数据库。请确保 `static\tts_cache\` 目录与 `qms-mini.exe` 位于同一级目录。
3. 选择以下 2 种启动方式之一：
   - **试运行 / 实时查看控制台日志**：双击 **`START_QMS.bat`**。
   - **后台静默运行 + 开机自启 + 开放局域网防火墙**：右键点击 **`SETUP_WINDOWS.bat` → 以管理员身份运行（Run as administrator）**。

---

## `C:\QMS_Mini\` 内附实用脚本说明

> 注意：请保留压缩包中的原始 `.bat` 文件名。

| 脚本文件 | 功能说明 |
| :--- | :--- |
| `START_QMS.bat` | 在控制台窗口直接启动服务器（端口 `8008`） |
| `SETUP_WINDOWS.bat` | 通过任务计划程序注册后台自启（`QMS_Mini_Appliance`）并放行 TCP `8008` 防火墙 |
| `BACKUP_DB.bat` | 在软件运行状态下热备份 SQLite 数据库至 `data\backups\` |
| `KHOA_CSDL.bat` | 检查 SQLCipher 加密密钥、导出恢复密钥（Recovery Key）或在迁移机器时重新绑定密钥 |
| `GET_MACHINE_ID.bat` | 快速查看本机 **UDID**，用于续费 Pro 授权 |
| `CAI_CHUNG_CHI_QZ_TRAY.bat` | 自动为 QZ Tray 安装受信任证书 `override.crt`（实现无弹窗静默打印） |
| `REMOVE_AUTOSTART.bat` | 关闭 Windows 开机自启 |
| `XOA_HE_THONG.bat` | 快速卸载系统（可选择保留或清空 `data\` 数据目录） |

---

## Windows 常见故障排查

- **端口 `8008` 被占用**：启动 `START_QMS.bat` 前，请先关闭占用 `8008` 端口的其他程序。
- **将 `data\` 复制到另一台 Windows 电脑后提示解密失败（`DPAPI / CryptUnprotectData`）**：
  - 迁移前：先通过 `KHOA_CSDL.bat`（或在后台 `/admin/settings`）导出 **恢复密钥（Recovery Key）**。
  - 在新电脑上：运行 `KHOA_CSDL.bat` → 选择 `[3] Gan lai khoa CSDL` 并输入恢复密钥，即可安全解锁原有数据库。
