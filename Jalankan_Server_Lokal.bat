@echo off
title Server Lokal Kuis ASAS PAI SD
echo ========================================================
echo   MENJALANKAN SERVER LOKAL KUIS ASAS PAI SD (PORT 8080)
echo ========================================================
echo.
echo Aplikasi dapat diakses di: http://localhost:8080
echo.
echo Tekan Ctrl+C untuk menghentikan server jika sudah selesai.
echo ========================================================
start http://localhost:8080
python -m http.server 8080
pause
