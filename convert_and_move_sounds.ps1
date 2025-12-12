# Convert WAV files to MP3 and move to public/sounds/
$soundsDir = Join-Path $PSScriptRoot "public\sounds"
$currentDir = $PSScriptRoot

Write-Host "============================================================"
Write-Host "Sound Files Converter & Organizer" -ForegroundColor Green
Write-Host "============================================================"
Write-Host ""

# Check if ffmpeg is available
$ffmpegAvailable = $false
try {
    $null = Get-Command ffmpeg -ErrorAction Stop
    $ffmpegAvailable = $true
    Write-Host "FFmpeg found - can convert WAV to MP3" -ForegroundColor Green
} catch {
    Write-Host "FFmpeg not found - will need manual conversion" -ForegroundColor Yellow
    Write-Host "  Download from: https://ffmpeg.org/download.html" -ForegroundColor Cyan
    Write-Host "  Or use online converter: https://cloudconvert.com/wav-to-mp3" -ForegroundColor Cyan
}

Write-Host ""

# Find sound files in current directory
$soundFiles = Get-ChildItem -Path $currentDir -Filter "*.wav" -File
$mp3Files = Get-ChildItem -Path $currentDir -Filter "*.mp3" -File

Write-Host "Found sound files:" -ForegroundColor Cyan
Write-Host ""

$filesToProcess = @()

# Process WAV files
foreach ($file in $soundFiles) {
    $baseName = $file.BaseName
    $sizeKB = [math]::Round($file.Length / 1KB, 2)
    Write-Host "  WAV: $($file.Name) ($sizeKB KB)" -ForegroundColor White
    
    $mp3Path = Join-Path $soundsDir "$baseName.mp3"
    
    if ($ffmpegAvailable) {
        Write-Host "    Will convert to: $baseName.mp3" -ForegroundColor Gray
        $filesToProcess += @{
            Source = $file.FullName
            Dest = $mp3Path
            Name = $baseName
            Type = "WAV"
        }
    } else {
        Write-Host "    Need to convert manually to: $baseName.mp3" -ForegroundColor Yellow
    }
}

# Process MP3 files
foreach ($file in $mp3Files) {
    $baseName = $file.BaseName
    $sizeKB = [math]::Round($file.Length / 1KB, 2)
    Write-Host "  MP3: $($file.Name) ($sizeKB KB)" -ForegroundColor White
    
    $destPath = Join-Path $soundsDir "$baseName.mp3"
    
    if (-not (Test-Path $destPath)) {
        Write-Host "    Will copy to: public/sounds/$baseName.mp3" -ForegroundColor Gray
        $filesToProcess += @{
            Source = $file.FullName
            Dest = $destPath
            Name = $baseName
            Type = "MP3"
        }
    } else {
        Write-Host "    Already exists in public/sounds/" -ForegroundColor Green
    }
}

Write-Host ""

if ($filesToProcess.Count -eq 0) {
    Write-Host "No files to process." -ForegroundColor Yellow
    exit
}

# Process files
Write-Host "Processing files..." -ForegroundColor Cyan
Write-Host ""

foreach ($file in $filesToProcess) {
    Write-Host "Processing: $($file.Name)..." -ForegroundColor White
    
    if ($file.Type -eq "WAV" -and $ffmpegAvailable) {
        # Convert WAV to MP3 using ffmpeg
        try {
            # Compress ambient-hum more aggressively if it's too large
            $bitrate = if ($file.Name -eq "ambient-hum") { "64k" } else { "128k" }
            
            $ffmpegArgs = "-i `"$($file.Source)`" -codec:a libmp3lame -b:a $bitrate -y `"$($file.Dest)`""
            
            $process = Start-Process -FilePath "ffmpeg" -ArgumentList $ffmpegArgs -Wait -NoNewWindow -PassThru
            
            if ($process.ExitCode -eq 0) {
                $newSize = (Get-Item $file.Dest).Length / 1KB
                Write-Host "  Converted to MP3 ($([math]::Round($newSize, 2)) KB)" -ForegroundColor Green
            } else {
                Write-Host "  Conversion failed" -ForegroundColor Red
            }
        } catch {
            Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
        }
    } elseif ($file.Type -eq "MP3") {
        # Copy MP3 file
        try {
            Copy-Item -Path $file.Source -Destination $file.Dest -Force
            Write-Host "  Copied to public/sounds/" -ForegroundColor Green
        } catch {
            Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
        }
    } else {
        Write-Host "  Manual conversion needed (FFmpeg not available)" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "============================================================"
Write-Host "Summary:" -ForegroundColor Yellow
Write-Host ""

# Check what's in public/sounds now
$finalFiles = Get-ChildItem -Path $soundsDir -Filter "*.mp3" -File
Write-Host "Files in public/sounds/:" -ForegroundColor Cyan
foreach ($file in $finalFiles) {
    $size = [math]::Round($file.Length / 1KB, 2)
    Write-Host "  $($file.Name) ($size KB)" -ForegroundColor Green
}

Write-Host ""
Write-Host "Note: OGG files are optional - MP3 works in all browsers" -ForegroundColor Gray
Write-Host "============================================================"
