@echo off
title Portfolio Hanif - Build and Package ZIP

echo ============================================================
echo   PORTFOLIO HANIF - PRODUCTION BUILD & ZIP PACKAGER
echo   Target: F:\PortofolioHanif\porto-lengkap.zip (InfinityFree)
echo ============================================================
echo.

cd /d "F:\PortofolioHanif\portfolio-vue"

echo [1/3] Menjalankan Vite Production Build...
set "NODE_BIN=C:\Program Files\Adobe\Adobe Creative Cloud Experience\libs\node.exe"
if exist "%NODE_BIN%" (
    "%NODE_BIN%" "node_modules\vite\bin\vite.js" build
) else (
    call npx vite build
)

if %ERRORLEVEL% neq 0 (
    echo [ERROR] Build Vite gagal! Periksa error di atas.
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo [2/3] Mengemas arsip porto-lengkap.zip dengan .NET ZipArchive (100% POSIX Forward-Slash Linux & cPanel Compatible)...
powershell -NoProfile -Command "Add-Type -AssemblyName System.IO.Compression; Add-Type -AssemblyName System.IO.Compression.FileSystem; $src = 'F:\PortofolioHanif\portfolio-vue\dist'; $zip = 'F:\PortofolioHanif\porto-lengkap.zip'; $temp = 'F:\PortofolioHanif\temp_dist_pack'; Remove-Item $zip -Force -ErrorAction SilentlyContinue; Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue; Copy-Item -Path $src -Destination $temp -Recurse; Remove-Item \"$temp\undangan-tk-aba-12\assets\nina.mp3\" -Force -ErrorAction SilentlyContinue; $zipStream = [System.IO.File]::Open($zip, [System.IO.FileMode]::Create); $archive = New-Object System.IO.Compression.ZipArchive($zipStream, [System.IO.Compression.ZipArchiveMode]::Create); $files = Get-ChildItem -Path $temp -Recurse -File; foreach ($f in $files) { $rel = $f.FullName.Substring($temp.Length + 1).Replace('\', '/'); $e = $archive.CreateEntry($rel, [System.IO.Compression.CompressionLevel]::Optimal); $es = $e.Open(); $fs = [System.IO.File]::OpenRead($f.FullName); $fs.CopyTo($es); $fs.Dispose(); $es.Dispose(); }; $archive.Dispose(); $zipStream.Dispose(); Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue;"

echo.
echo [3/3] Memeriksa ukuran berkas...
powershell -NoProfile -Command "Get-Item 'F:\PortofolioHanif\porto-lengkap.zip' | Select-Object Name, Length, @{Name='SizeMB'; Expression={[math]::Round($_.Length / 1MB, 2)}} | Format-Table -AutoSize"

echo.
echo ============================================================
echo [SELESAI] Arsip porto-lengkap.zip berhasil diperbarui di luar portfolio-vue!
echo Siap diunggah dan diekstrak langsung ke dalam folder htdocs/ InfinityFree.
echo ============================================================
echo.
pause
