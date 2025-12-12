# Quick Setup Guide

## Step 1: Add Sound Files

Place the following audio files in `public/sounds/`:

- `ambient-hum.mp3` and `ambient-hum.ogg`
- `hover-bleep.mp3` and `hover-bleep.ogg`
- `click.mp3` and `click.ogg`
- `countdown-beep.mp3` and `countdown-beep.ogg`
- `launch-whoosh.mp3` and `launch-whoosh.ogg`
- `reveal-sweep.mp3` and `reveal-sweep.ogg`

See `public/sounds/README.md` for detailed specifications.

## Step 2: Open the Website

### Option A: Direct File Open
Simply open `src/index.html` in your browser.

### Option B: Local Server (Recommended)
```bash
# Navigate to project root
cd /path/to/lunch

# Using Python 3
python -m http.server 8000

# Using Node.js (if you have http-server installed)
npx http-server -p 8000

# Then visit: http://localhost:8000/src/
```

## Step 3: Test

1. You should see the "TAP TO LAUNCH" button
2. Raining icons should be animating in the background
3. Hover over the button - you should hear a bleep (if sound files are added)
4. Click the button or press Enter
5. Watch the countdown (3 → 2 → 1)
6. See the reveal animation

## Troubleshooting

### No Sound?
- Check browser console for errors
- Ensure sound files are in `public/sounds/` directory
- Verify file names match exactly (case-sensitive)
- Check browser audio permissions

### Rain Icons Not Showing?
- Check browser console for JavaScript errors
- Verify `main.js` is loaded correctly
- Ensure CSS is loading (`styles.css`)

### Countdown Not Working?
- Check browser console for errors
- Verify all event listeners are attached
- Test keyboard Enter key as alternative

## Browser Compatibility

- ✅ Chrome/Edge (latest)
- ✅ Firefox (latest)
- ✅ Safari (latest)
- ✅ Mobile browsers (iOS Safari, Chrome Mobile)

## Notes

- Audio requires user interaction (browser policy)
- Ambient sound starts on first user interaction
- All animations are CSS-based for 60fps performance
- Reduced motion is supported via `prefers-reduced-motion`



