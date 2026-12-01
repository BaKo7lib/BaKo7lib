$exe = "$env:TEMP\BaKo7lib.exe"

$url = "https://github.com/BaKo7lib/BaKo7lib/raw/refs/heads/main/BaKo7lib.exe"

Write-Host "Checking for BaKo7lib updates..." -ForegroundColor Cyan

try {
    Invoke-WebRequest -Uri $url -OutFile $exe -UseBasicParsing -ErrorAction Stop

    $size = (Get-Item $exe).Length
    Write-Host "Downloaded size: $size bytes"

    if ($size -lt 10000000) {
        throw "Downloaded file is too small. Expected around 19.2 MB."
    }

    Write-Host "BaKo7lib downloaded successfully!" -ForegroundColor Green
    Start-Process $exe
}
catch {
    Write-Host "Download failed!" -ForegroundColor Red
    Write-Host $_.Exception.Message
}
