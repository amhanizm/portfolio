Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$src = 'F:\PortofolioHanif\portfolio-vue\dist'
$zip = 'F:\PortofolioHanif\porto-lengkap.zip'
$temp = 'F:\PortofolioHanif\temp_dist_pack'

if (Test-Path $zip) { Remove-Item $zip -Force }
if (Test-Path $temp) { Remove-Item $temp -Recurse -Force }

Copy-Item -Path $src -Destination $temp -Recurse

# Exclude large audio file if present to strictly keep under InfinityFree 10 MB limit
$ninaMp3 = Join-Path $temp "undangan-tk-aba-12\assets\nina.mp3"
if (Test-Path $ninaMp3) { Remove-Item $ninaMp3 -Force }

$zipStream = [System.IO.File]::Open($zip, [System.IO.FileMode]::Create)
$archive = New-Object System.IO.Compression.ZipArchive($zipStream, [System.IO.Compression.ZipArchiveMode]::Create)

$files = Get-ChildItem -Path $temp -Recurse -File
foreach ($f in $files) {
    # Ensure entry name strictly uses POSIX forward slashes
    $rel = $f.FullName.Substring($temp.Length + 1).Replace('\', '/')
    $e = $archive.CreateEntry($rel, [System.IO.Compression.CompressionLevel]::Optimal)
    $es = $e.Open()
    $fs = [System.IO.File]::OpenRead($f.FullName)
    $fs.CopyTo($es)
    $fs.Dispose()
    $es.Dispose()
}

$archive.Dispose()
$zipStream.Dispose()
Remove-Item $temp -Recurse -Force

Get-Item $zip | Select-Object Name, Length, @{Name='SizeMB'; Expression={[math]::Round($_.Length / 1MB, 2)}} | Format-Table -AutoSize
Write-Host "ZIP packaging completed successfully with pure POSIX paths!"

