# Convert WAV files in public/sounds/ to MP3
$soundsDir = Join-Path $PSScriptRoot "public\sounds"

Write-Host "============================================================"
Write-Host "Converting WAV files to MP3" -ForegroundColor Green
Write-Host "============================================================"
Write-Host ""

# Check for WAV files
$wavFiles = Get-ChildItem -Path $soundsDir -Filter "*.wav" -File

if ($wavFiles.Count -eq 0) {
    Write-Host "No WAV files found in public/sounds/" -ForegroundColor Yellow
    exit
}

Write-Host "Found $($wavFiles.Count) WAV file(s):" -ForegroundColor Cyan
foreach ($file in $wavFiles) {
    $sizeMB = [math]::Round($file.Length / 1MB, 2)
    Write-Host "  - $($file.Name) ($sizeMB MB)" -ForegroundColor White
}
Write-Host ""

# Check if ffmpeg is available
$ffmpegPath = $null
$possiblePaths = @(
    "ffmpeg",
    "C:\ffmpeg\bin\ffmpeg.exe",
    "$env:ProgramFiles\ffmpeg\bin\ffmpeg.exe",
    "$env:LOCALAPPDATA\ffmpeg\bin\ffmpeg.exe"
)

foreach ($path in $possiblePaths) {
    try {
        if (Get-Command $path -ErrorAction Stop) {
            $ffmpegPath = $path
            break
        }
    } catch {
        if (Test-Path $path) {
            $ffmpegPath = $path
            break
        }
    }
}

if ($ffmpegPath) {
    Write-Host "FFmpeg found! Converting files..." -ForegroundColor Green
    Write-Host ""
    
    foreach ($wavFile in $wavFiles) {
        $mp3Name = $wavFile.BaseName + ".mp3"
        $mp3Path = Join-Path $soundsDir $mp3Name
        
        Write-Host "Converting: $($wavFile.Name)..." -ForegroundColor Cyan
        
        # Use lower bitrate for ambient-hum (it's huge!)
        $bitrate = if ($wavFile.BaseName -eq "ambient-hum") { "64k" } else { "128k" }
        
        $ffmpegArgs = @(
            "-i", "`"$($wavFile.FullName)`"",
            "-codec:a", "libmp3lame",
            "-b:a", $bitrate,
            "-y",
            "`"$mp3Path`""
        )
        
        try {
            $process = Start-Process -FilePath $ffmpegPath -ArgumentList $ffmpegArgs -Wait -NoNewWindow -PassThru
            
            if ($process.ExitCode -eq 0 -and (Test-Path $mp3Path)) {
                $newSize = [math]::Round((Get-Item $mp3Path).Length / 1KB, 2)
                Write-Host "  [OK] Created: $mp3Name ($newSize KB)" -ForegroundColor Green
            } else {
                Write-Host "  [FAIL] Conversion failed" -ForegroundColor Red
            }
        } catch {
            Write-Host "  ✗ Error: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
    
    Write-Host ""
    Write-Host "============================================================"
    Write-Host "Conversion complete!" -ForegroundColor Green
    Write-Host ""
    Write-Host "You can now delete the WAV files if you want." -ForegroundColor Gray
    Write-Host "============================================================"
    
} else {
    Write-Host "FFmpeg not found. Here are your options:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Option 1: Install FFmpeg" -ForegroundColor Cyan
    Write-Host "  1. Download from: https://ffmpeg.org/download.html" -ForegroundColor White
    Write-Host "  2. Extract and add to PATH" -ForegroundColor White
    Write-Host "  3. Run this script again" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 2: Use Online Converter (Easiest)" -ForegroundColor Cyan
    Write-Host "  1. Go to: https://cloudconvert.com/wav-to-mp3" -ForegroundColor White
    Write-Host "  2. Upload each WAV file" -ForegroundColor White
    Write-Host "  3. Download MP3 and save to public/sounds/" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 3: Use Audacity (Free Software)" -ForegroundColor Cyan
    Write-Host "  1. Download: https://www.audacityteam.org/" -ForegroundColor White
    Write-Host "  2. Open each WAV file" -ForegroundColor White
    Write-Host "  3. File → Export → Export as MP3" -ForegroundColor White
    Write-Host "  4. Save in public/sounds/ folder" -ForegroundColor White
    Write-Host ""
    Write-Host "============================================================"
    Write-Host ""
    Write-Host "Current files in public/sounds/:" -ForegroundColor Cyan
    $allFiles = Get-ChildItem -Path $soundsDir -File
    foreach ($file in $allFiles) {
        if ($file.Extension -eq ".wav") {
            Write-Host "  [WAV] $($file.Name) - needs conversion" -ForegroundColor Yellow
        } elseif ($file.Extension -eq ".mp3") {
            Write-Host "  [MP3] $($file.Name) - ready!" -ForegroundColor Green
        }
    }
}

