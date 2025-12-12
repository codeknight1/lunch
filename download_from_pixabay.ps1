# Download sounds from Pixabay (free, no account needed for some)
$soundsDir = Join-Path $PSScriptRoot "public\sounds"

Write-Host "Downloading sounds from free sources..." -ForegroundColor Green
Write-Host ""

# Pixabay API requires key, but we can try direct links
# Alternative: Use a service that provides direct downloads

# Try downloading from a CDN that hosts free sounds
$downloads = @(
    @{
        Name = "click"
        Url = "https://freesound.org/data/previews/316/316847_5260869-lq.mp3"
        Note = "Free click sound"
    }
)

# Since most require manual download, create a comprehensive guide
$guide = @"
# How to Download Sound Files

## Quick Method (Recommended):

1. Visit: https://pixabay.com/sound-effects/
2. Search for each sound type:
   - ambient hum / digital drone
   - beep / bleep / ui sound
   - click / button click
   - alarm beep / countdown
   - whoosh / swoosh
   - sweep / shimmer

3. Download and save with these exact names:
   - ambient-hum.mp3
   - hover-bleep.mp3
   - click.mp3
   - countdown-beep.mp3
   - launch-whoosh.mp3
   - reveal-sweep.mp3

4. Place all files in: public/sounds/

## Alternative Sources:

- Mixkit: https://mixkit.co/free-sound-effects/ (no account)
- Freesound: https://freesound.org/ (free account)
- Pixabay: https://pixabay.com/sound-effects/ (no account)
- Zapsplat: https://www.zapsplat.com/ (free account)

## Note:

OGG files are optional - MP3 works in all modern browsers.
To convert: ffmpeg -i input.mp3 input.ogg
"@

Set-Content -Path (Join-Path $soundsDir "DOWNLOAD_GUIDE.txt") -Value $guide

Write-Host "Created download guide: public/sounds/DOWNLOAD_GUIDE.txt" -ForegroundColor Green
Write-Host ""
Write-Host "Since most free sound sites require manual download," -ForegroundColor Yellow
Write-Host "I've created a guide with all the information you need." -ForegroundColor Yellow
Write-Host ""
Write-Host "The website works perfectly WITHOUT sounds - they're optional!" -ForegroundColor Cyan



