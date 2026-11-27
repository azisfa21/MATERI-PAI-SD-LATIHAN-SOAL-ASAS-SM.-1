@echo off
title Push Kuis ASAS PAI ke GitHub
color 0A
echo =================================================================
echo        UPLOAD / PUSH KUIS ASAS PAI KE GITHUB & GITHUB PAGES
echo =================================================================
echo.
echo Pastikan Anda sudah membuat repositori baru di https://github.com/new
echo.
set /p REPO_URL="Masukkan URL Repositori GitHub Anda (contoh: https://github.com/username/kuis-pai.git): "

if "%REPO_URL%"=="" (
    echo.
    echo [ERROR] URL repositori tidak boleh kosong.
    echo Silakan jalankan kembali file ini.
    pause
    exit /b
)

echo.
echo Menghubungkan remote GitHub...
"%~dp0git\cmd\git.exe" remote remove origin 2>nul
"%~dp0git\cmd\git.exe" remote add origin %REPO_URL%
"%~dp0git\cmd\git.exe" branch -M main

echo.
echo Mengunggah file ke GitHub (branch main)...
"%~dp0git\cmd\git.exe" push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo =================================================================
    echo   [BERHASIL!] File telah sukses terunggah ke GitHub!
    echo =================================================================
    echo.
    echo Langkah Terakhir mengaktifkan link Website (GitHub Pages):
    echo 1. Buka repositori Anda di github.com
    echo 2. Klik menu 'Settings' ^> pilih 'Pages' di sebelah kiri
    echo 3. Pada 'Branch', pilih 'main' dan klik 'Save'
    echo 4. Dalam 1-2 menit, link aplikasi kuis Anda akan online!
    echo.
) else (
    echo.
    echo [INFO] Jika diminta login, silakan masukkan Personal Access Token (PAT)
    echo atau login melalui peramban/GitHub.
)
pause
