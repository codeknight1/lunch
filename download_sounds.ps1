# PowerShell script to download sound files for eGovKT launch website
# Run with: .\download_sounds.ps1

$soundsDir = Join-Path $PSScriptRoot "public\sounds"
if (-not (Test-Path $soundsDir)) {
    New-Item -ItemType Directory -Path $soundsDir -Force | Out-Null
}

Write-Host "=" -NoNewline
Write-Host ("=" * 59)
Write-Host "eGovKT Sound Files Downloader" -ForegroundColor Green
Write-Host "=" -NoNewline
Write-Host ("=" * 59)
Write-Host ""

# Free sound URLs from various sources
$soundUrls = @{
    "ambient-hum" = @{
        "description" = "Soft low-frequency digital hum (loopable)"
        "mixkit" = "https://mixkit.co/free-sound-effects/ambient/"
        "freesound" = "https://freesound.org/search/?q=ambient+hum+digital+low+frequency"
    }
    "hover-bleep" = @{
        "description" = "Subtle digital bleep sound"
        "mixkit" = "https://mixkit.co/free-sound-effects/ui/"
        "freesound" = "https://freesound.org/search/?q=bleep+beep+digital+ui"
    }
    "click" = @{
        "description" = "Soft digital click sound"
        "mixkit" = "https://mixkit.co/free-sound-effects/click/"
        "freesound" = "https://freesound.org/search/?q=click+digital+button"
    }
    "countdown-beep" = @{
        "description" = "Loud beeping tone"
        "mixkit" = "https://mixkit.co/free-sound-effects/alarm/"
        "freesound" = "https://freesound.org/search/?q=beep+countdown+alert"
    }
    "launch-whoosh" = @{
        "description" = "Deep whoosh + rising digital tone"
        "mixkit" = "https://mixkit.co/free-sound-effects/whoosh/"
        "freesound" = "https://freesound.org/search/?q=whoosh+launch+swoosh"
    }
    "reveal-sweep" = @{
        "description" = "Shimmering digital sweep SFX"
        "mixkit" = "https://mixkit.co/free-sound-effects/sweep/"
        "freesound" = "https://freesound.org/search/?q=sweep+reveal+shimmer+digital"
    }
}

Write-Host "MANUAL DOWNLOAD INSTRUCTIONS:" -ForegroundColor Yellow
Write-Host ("-" * 60)
Write-Host ""
Write-Host "I'll help you download sounds from free sources."
Write-Host ""

# Try to download from a direct source (Mixkit has direct downloads)
Write-Host "Attempting to find and download sounds..." -ForegroundColor Cyan
Write-Host ""

$downloaded = 0
$failed = 0

foreach ($soundName in $soundUrls.Keys) {
    $sound = $soundUrls[$soundName]
    Write-Host "Processing: $soundName" -ForegroundColor White
    Write-Host "  Description: $($sound.description)" -ForegroundColor Gray
    
    # Try to download from Mixkit (they have direct download links)
    # Note: Mixkit requires clicking through their site, so we'll provide instructions
    
    $mp3Path = Join-Path $soundsDir "$soundName.mp3"
    $oggPath = Join-Path $soundsDir "$soundName.ogg"
    
    if ((Test-Path $mp3Path) -and (Test-Path $oggPath)) {
        Write-Host "  ✓ Already exists" -ForegroundColor Green
        $downloaded++
        continue
    }
    
    Write-Host "  - Visit Mixkit: $($sound.mixkit)" -ForegroundColor Cyan
    Write-Host "  - Or Freesound: $($sound.freesound)" -ForegroundColor Cyan
    Write-Host "  - Save as: $soundName.mp3 and $soundName.ogg" -ForegroundColor Yellow
    Write-Host ""
}

Write-Host ""
Write-Host "=" -NoNewline
Write-Host ("=" * 59)
Write-Host "QUICK DOWNLOAD OPTION:" -ForegroundColor Green
Write-Host ("-" * 60)
Write-Host ""
Write-Host "I can open the browser to help you download sounds."
Write-Host "Would you like me to:" -ForegroundColor Yellow
Write-Host "1. Open Mixkit in your browser (recommended - no account needed)"
Write-Host "2. Create a batch download script"
Write-Host "3. Generate placeholder sounds"
Write-Host ""

# Create a helper HTML file that opens all the links
$helperHtml = '<!DOCTYPE html>
<html>
<head>
    <title>Sound Download Helper</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; background: #0E1A14; color: #fff; }
        .sound-item { margin: 20px 0; padding: 15px; background: rgba(0,152,50,0.1); border-left: 3px solid #009832; }
        .links { margin-top: 10px; }
        a { color: #49e619; margin-right: 15px; text-decoration: none; }
        a:hover { text-decoration: underline; }
        h1 { color: #49e619; }
        code { background: rgba(0,0,0,0.3); padding: 2px 6px; border-radius: 3px; }
    </style>
</head>
<body>
    <h1>eGovKT Sound Files - Download Helper</h1>
    <p>Click the links below to download each sound file. Save them in the <code>public/sounds/</code> directory.</p>'

foreach ($soundName in $soundUrls.Keys) {
    $sound = $soundUrls[$soundName]
    $helperHtml += @"
    <div class="sound-item">
        <h3>$soundName</h3>
        <p>$($sound.description)</p>
        <div class="links">
            <a href="$($sound.mixkit)" target="_blank">Download from Mixkit</a>
            <a href="$($sound.freesound)" target="_blank">Download from Freesound</a>
        </div>
        <p><strong>Save as:</strong> <code>$soundName.mp3</code> and <code>$soundName.ogg</code></p>
    </div>
"@
}

$helperHtml += '</body>
</html>'

$helperPath = Join-Path $soundsDir "download_helper.html"
$helperHtml | Out-File -FilePath $helperPath -Encoding UTF8

Write-Host "✓ Created download helper: public/sounds/download_helper.html" -ForegroundColor Green
Write-Host ""
Write-Host "Open this file in your browser to access all download links!" -ForegroundColor Cyan
Write-Host ""

# Ask if user wants to open it
$open = Read-Host "Open download helper in browser? (y/n)"
if ($open -eq "y" -or $open -eq "Y") {
    Start-Process $helperPath
}

Write-Host ""
Write-Host "=" -NoNewline
Write-Host ("=" * 59)
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. Download all 6 sound files (MP3 and OGG formats)"
Write-Host "2. Place them in: public/sounds/"
Write-Host "3. Ensure filenames match exactly (case-sensitive)"
Write-Host "4. Test the website - sounds will work once files are added"
Write-Host "=" -NoNewline
Write-Host ("=" * 59)

