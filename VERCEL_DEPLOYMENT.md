# Vercel Deployment Fix

## Issue Fixed:
The sound files weren't loading on Vercel because the paths were incorrect.

## Changes Made:

1. **Updated audio paths in `src/index.html`:**
   - Changed from: `../public/sounds/` (relative path)
   - Changed to: `/sounds/` (absolute path from root)
   - Vercel serves files from `public/` folder at the root URL

2. **Created `vercel.json` configuration:**
   - Sets up proper routing
   - Adds caching headers for audio files
   - Enables CORS for audio files

## How Vercel Serves Files:

- Files in `public/` folder → served from root `/`
- `public/sounds/file.wav` → accessible at `/sounds/file.wav`
- `src/index.html` → served from `/src/index.html` or root `/` (with rewrite)

## After Deployment:

1. Make sure all sound files are in `public/sounds/` folder
2. Push changes to your repository
3. Vercel will automatically redeploy
4. Sounds should now work!

## Testing:

After deployment, check:
1. Open browser console (F12)
2. Look for any 404 errors on audio files
3. Test each sound interaction:
   - Hover over button (should hear hover-bleep)
   - Click button (should hear click)
   - Countdown (should hear beeps)
   - Launch (should hear whoosh)
   - Reveal (should hear sweep)

## If Sounds Still Don't Work:

1. **Check file sizes:**
   - Large WAV files (>10MB) might timeout
   - Consider converting to MP3

2. **Check browser console:**
   - Look for CORS errors
   - Look for 404 errors
   - Check network tab for failed requests

3. **Verify file paths:**
   - Visit: `https://your-domain.vercel.app/sounds/ambient-hum.wav`
   - Should download or play the file
   - If 404, files aren't in `public/sounds/`

4. **Check Vercel build logs:**
   - Ensure `public/` folder is included in deployment
   - Check for any build errors

## File Structure for Vercel:

```
/
├── public/
│   └── sounds/
│       ├── ambient-hum.wav
│       ├── hover-bleep.wav
│       ├── click.mp3
│       ├── countdown-beep.wav
│       ├── launch-whoosh.wav
│       └── reveal-sweep.wav
├── src/
│   ├── index.html (uses /sounds/ paths)
│   ├── styles.css
│   └── main.js
└── vercel.json
```

## Note on Large Files:

The `ambient-hum.wav` file is 22MB - this is very large for web:
- May take time to load
- May timeout on slow connections
- Consider converting to MP3 (64kbps) to reduce to ~1-2MB

