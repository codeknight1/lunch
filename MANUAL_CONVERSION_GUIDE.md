# Manual Sound File Conversion Guide

## Your Current Files:

Based on what you have:
- ✅ **ambient-hum.wav** (22,844 KB - very large!)
- ✅ **countdown-beep.wav** (332 KB)
- ✅ **hover-bleep.wav** (862 KB)
- ✅ **launch-whoosh.wav** (1,227 KB)
- ✅ **reveal-sweep.wav** (1,091 KB)
- ✅ **click.mp3** (41 KB - already MP3!)

## What You Need to Do:

### Step 1: Convert WAV to MP3

You have 5 WAV files that need to be converted to MP3.

**Option A: Use Online Converter (Easiest)**
1. Go to: https://cloudconvert.com/wav-to-mp3
2. Upload each WAV file
3. Convert to MP3
4. Download the MP3 files

**Option B: Use FFmpeg (If Installed)**
Run the provided script: `.\convert_and_move_sounds.ps1`

**Option C: Use Audacity (Free Software)**
1. Download Audacity: https://www.audacityteam.org/
2. Open each WAV file
3. File → Export → Export as MP3
4. Choose quality: 128 kbps (or 64 kbps for ambient-hum to reduce size)

### Step 2: Rename Files

Make sure files are named exactly:
- `ambient-hum.mp3`
- `countdown-beep.mp3`
- `hover-bleep.mp3`
- `launch-whoosh.mp3`
- `reveal-sweep.mp3`
- `click.mp3` (already correct!)

### Step 3: Move Files

Move all MP3 files to: `public/sounds/`

You can:
- Drag and drop them into `public/sounds/` folder
- Or run: `.\convert_and_move_sounds.ps1` (if you have FFmpeg)

## Important Notes:

### ⚠️ Ambient-Hum File Size

Your `ambient-hum.wav` is **22MB** - that's very large for web audio!

**Recommendations:**
- Convert to MP3 with **64 kbps** bitrate (will reduce to ~1-2 MB)
- Or find a shorter/lighter version
- The website will work fine, but large files load slowly

### ✅ Click File

Your `click.mp3` is already perfect! Just move it to `public/sounds/`

## Quick Checklist:

- [ ] Convert `ambient-hum.wav` → `ambient-hum.mp3` (compress to reduce size)
- [ ] Convert `countdown-beep.wav` → `countdown-beep.mp3`
- [ ] Convert `hover-bleep.wav` → `hover-bleep.mp3`
- [ ] Convert `launch-whoosh.wav` → `launch-whoosh.mp3`
- [ ] Convert `reveal-sweep.wav` → `reveal-sweep.mp3`
- [ ] Move `click.mp3` to `public/sounds/`
- [ ] Move all converted MP3 files to `public/sounds/`

## After Conversion:

Once all files are in `public/sounds/` as MP3 files, your website will have full sound support!

Test by opening: `src/index.html`

