#!/usr/bin/env bash
# ==============================================================================
# Cài đặt tự động QMS Freemium v2.1.0 cho Linux 64-bit (Ubuntu / Debian / ...)
# Chạy: chmod +x CAI_DAT_QMS_LINUX.sh && sudo ./CAI_DAT_QMS_LINUX.sh
# ==============================================================================
set -euo pipefail

echo "===================================================================="
echo "  CAI DAT TU DONG HE THONG QMS FREEMIUM v2.1.0 - LINUX 64-BIT"
echo "  - Mien phi Goi so Tron doi (8 Quay, 10 Dich vu, 2 TV, QZ Tray, TTS)"
echo "  - Tang san 30 ngay Dung thu Full Pro ngay khi cai xong"
echo "===================================================================="

if [ "${EUID:-$(id -u)}" -ne 0 ]; then
    if command -v sudo >/dev/null 2>&1; then
        exec sudo bash "$0" "$@"
    fi
    echo "[LOI] Can quyen root/sudo de cai dat vao /opt/qms-mini va bat systemd."
    exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
    echo "[LOI] Thieu lenh 'curl'. Cai nhanh bang: apt update && apt install -y curl"
    exit 1
fi

if curl -fsSL "https://get.301258.xyz/freemium-linux" | bash; then
    echo ""
    echo "Hoan tat! Dang nhap Quan tri tai http://localhost:8008/admin (admin / admin123)."
    exit 0
fi

echo ""
echo "[DU PHONG OFFLINE] Khong ket noi duoc may chu truc tuyen."
echo "  1. Tai goi QMS-Freemium-Linux-x64.tar.gz tai:"
echo "     https://github.com/qwzxcv12/QMS-1.0/releases/latest"
echo "  2. Giai nen vao ~/QMS_Mini/, chay ./START_QMS.sh hoac sudo ./SETUP_LINUX.sh"
echo "  3. Ho tro Zalo / DT: 0355.828.248"
exit 1
