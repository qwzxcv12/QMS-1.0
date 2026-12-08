@echo off
title Cai dat QMS Freemium v2.1.0 (Windows 64-bit)
echo ====================================================================
echo   CAI DAT TU DONG HE THONG QMS FREEMIUM v2.1.0 - WINDOWS 64-BIT
echo   - Mien phi Goi so Tron doi (8 Quay, 10 Dich vu, 2 TV, QZ Tray, TTS)
echo   - Tang san 30 ngay Dung thu Full Pro ngay khi cai xong
echo ====================================================================
echo.

net session >nul 2>&1
if "%ERRORLEVEL%"=="0" goto run_install

echo Dang yeu cau quyen quan tri (Administrator)... Vui long chon Yes.
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b 0

:run_install
echo Dang tai va chay bo cai QMS Freemium tu https://get.301258.xyz/freemium-win ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { irm 'https://get.301258.xyz/freemium-win' | iex } catch { Write-Host ('[LOI] ' + $_.Exception.Message) -ForegroundColor Red; exit 1 }"
if "%ERRORLEVEL%"=="0" goto done_ok

echo.
echo [DU PHONG OFFLINE] Neu may khong tai duoc tu may chu truc tuyen:
echo   1. Tai goi day du (QMS-Freemium-Windows-x64.zip) tai:
echo      https://github.com/qwzxcv12/QMS-1.0/releases/latest
echo   2. Giai nen vao C:\QMS_Mini\ va chay START_QMS.bat hoac SETUP_WINDOWS.bat
echo   3. Ho tro Zalo / DT: 0355.828.248
pause
exit /b 1

:done_ok
echo.
echo Hoan tat! Dang nhap Quan tri tai http://localhost:8008/admin (admin / admin123).
pause
exit /b 0
