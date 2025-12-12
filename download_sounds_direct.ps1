# Direct download script for eGovKT sound files
$soundsDir = Join-Path $PSScriptRoot "public\sounds"
if (-not (Test-Path $soundsDir)) {
    New-Item -ItemType Directory -Path $soundsDir -Force | Out-Null
}

Write-Host "Downloading sound files..." -ForegroundColor Green
Write-Host ""

$downloads = @(
    @{ Name = "hover-bleep"; Url = "https://assets.mixkit.co/sfx/download/mixkit-game-click-1112.mp3" },
    @{ Name = "click"; Url = "https://assets.mixkit.co/sfx/download/mixkit-game-click-1112.mp3" },
    @{ Name = "countdown-beep"; Url = "https://assets.mixkit.co/sfx/download/mixkit-alarm-beep-988.mp3" },
    @{ Name = "launch-whoosh"; Url = "https://assets.mixkit.co/sfx/download/mixkit-whoosh-1104.mp3" },
    @{ Name = "reveal-sweep"; Url = "https://assets.mixkit.co/sfx/download/mixkit-sweep-1103.mp3" }
)

$downloaded = 0
$failed = 0

foreach ($sound in $downloads) {
    $mp3Path = Join-Path $soundsDir "$($sound.Name).mp3"
    
    Write-Host "Downloading: $($sound.Name)..." -ForegroundColor Cyan
    
    try {
        if (-not (Test-Path $mp3Path)) {
            Invoke-WebRequest -Uri $sound.Url -OutFile $mp3Path -ErrorAction Stop
            Write-Host "  Downloaded: $($sound.Name).mp3" -ForegroundColor Green
            $downloaded++
        } else {
            Write-Host "  Already exists: $($sound.Name).mp3" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "  Failed: $($sound.Name)" -ForegroundColor Red
        Write-Host "    Error: $($_.Exception.Message)" -ForegroundColor Red
        $failed++
    }
    Write-Host ""
}

# Create ambient-hum placeholder (longer file, needs special handling)
$ambientPath = Join-Path $soundsDir "ambient-hum.mp3"
if (-not (Test-Path $ambientPath)) {
    Write-Host "Note: ambient-hum.mp3 needs to be downloaded manually" -ForegroundColor Yellow
    Write-Host "  Visit: https://mixkit.co/free-sound-effects/ambient/" -ForegroundColor Cyan
    Write-Host ""
}

$separator = "=" * 60
Write-Host $separator
Write-Host "Download Summary:" -ForegroundColor Yellow
Write-Host "  Downloaded: $downloaded files" -ForegroundColor Green
$failColor = if ($failed -gt 0) { "Red" } else { "Green" }
Write-Host "  Failed: $failed files" -ForegroundColor $failColor
Write-Host ""
Write-Host "Note: OGG files are optional (MP3 works in all modern browsers)" -ForegroundColor Cyan
Write-Host "  To convert: ffmpeg -i input.mp3 input.ogg" -ForegroundColor Gray
Write-Host $separator
