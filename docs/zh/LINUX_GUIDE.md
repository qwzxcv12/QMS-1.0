# QMS Freemium Linux 64 位部署指南

> 🌐 **语言 / Language / Ngôn ngữ**: [🇻🇳 Tiếng Việt](../HUONG_DAN_LINUX.md) | [🇬🇧 English](../en/LINUX_GUIDE.md) | **🇨🇳 简体中文** • [⬅ 返回首页](../../README.zh.md)

支持 Ubuntu、Debian、Linux Mint、CentOS、Rocky Linux 及所有 `x86_64` 架构的 Linux 发行版（采用静态链接 **musl** 编译，不依赖宿主机 GLIBC 版本）。

---

## 方式 1 — 单命令自动安装（推荐）

打开终端 / SSH 并执行：
```bash
curl -fsSL https://get.301258.xyz/freemium-linux | sudo bash
```
或下载 [CAI_DAT_QMS_LINUX.sh](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/CAI_DAT_QMS_LINUX.sh) 后运行：
```bash
chmod +x CAI_DAT_QMS_LINUX.sh && sudo ./CAI_DAT_QMS_LINUX.sh
```
脚本会自动安装到 **`/opt/qms-mini`**，在防火墙（UFW / firewalld）放行 `8008` 和 `1883` 端口，并创建开机自启的 `systemd` 服务（`qms-mini.service`）。

---

## 方式 2 — 离线便携包部署（`.tar.gz`）

1. 下载 [**QMS-Freemium-Linux-x64.tar.gz**](https://github.com/qwzxcv12/QMS-1.0/releases/latest/download/QMS-Freemium-Linux-x64.tar.gz)。
2. 解压到用户目录并赋予可执行权限：
   ```bash
   tar -xzf QMS-Freemium-Linux-x64.tar.gz -C ~
   cd ~/QMS_Mini
   chmod +x qms-mini *.sh
   ```
3. 选择启动方式：
   - **试运行 / 实时查看终端日志**：
     ```bash
     ./START_QMS.sh
     ```
   - **注册为 `systemd` 后台服务并放行局域网防火墙**：
     ```bash
     sudo ./SETUP_LINUX.sh
     ```
   - 查看后台运行时的实时系统日志：
     ```bash
     journalctl -u qms-mini -f
     ```

---

## `~/QMS_Mini/`（或 `/opt/qms-mini/`）内置运维脚本列表

> 注意：请保留发布包中的原始 `.sh` 脚本文件名。

| 脚本 | 功能说明 |
| :--- | :--- |
| `./START_QMS.sh` | 在终端前台直接运行（端口 `8008`） |
| `sudo ./SETUP_LINUX.sh` | 注册 `qms-mini.service`（`systemd`）并放行防火墙 `8008`/`1883` 端口 |
| `./BACKUP_DB.sh` | 热备份 SQLite 数据库（`VACUUM INTO`）至 `data/backups/` |
| `./KHOA_CSDL.sh` | 管理 SQLCipher 加密密钥，并在迁移服务器时导出/导入恢复密钥 |
| `./GET_MACHINE_ID.sh` | 输出本机设备 **UDID** 标识 |
| `sudo ./CAI_CHUNG_CHI_QZ_TRAY.sh` | 在 Linux 上为 QZ Tray 安装受信任证书 `override.crt` |
| `sudo ./REMOVE_AUTOSTART.sh` | 停止并移除 `systemd` 开机自启 |
| `sudo ./XOA_HE_THONG.sh` | 卸载系统（支持选择保留或彻底删除 `data/` 目录） |
