@echo off
setlocal enabledelayedexpansion
title Portfolio Hanif - Git Auto Deploy

echo ============================================================
echo   PORTFOLIO HANIF - GIT AUTO DEPLOYMENT
echo   Target: https://github.com/amhanizm/portfolio.git
echo ============================================================
echo.

cd /d "F:\PortofolioHanif\portfolio-vue"

echo [1/3] Memeriksa status repositori...
git status -s

set /p COMMIT_MSG="Masukkan pesan commit (tekan Enter untuk default 'update konten website'): "
if "%COMMIT_MSG%"=="" set COMMIT_MSG=update konten website: %date% %time%

echo.
echo [2/3] Menambahkan perubahan dan membuat commit...
git add .
git commit -m "%COMMIT_MSG%"

echo.
echo [3/3] Mendorong ke branch main di GitHub...
git push origin main

if %ERRORLEVEL% equ 0 (
    echo.
    echo ============================================================
    echo [SUKSES] Berhasil di-push ke GitHub!
    echo GitHub Actions akan otomatis deploy ke InfinityFree via FTP.
    echo ============================================================
) else (
    echo.
    echo ============================================================
    echo [PERINGATAN] Push gagal atau tidak ada perubahan baru.
    echo Periksa koneksi internet atau status git Anda.
    echo ============================================================
)

echo.
pause

