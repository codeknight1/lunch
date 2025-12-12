# eGovKT Launch Website

Production-ready interactive launch experience for eGovKT (egovkt.com.ng).

## Features

- **Full-screen launch experience** with dark Matrix-inspired design
- **Raining SVG icons** with Matrix-style animation
- **Complete sound design** with ambient, hover, click, countdown, launch, and reveal sounds
- **Dramatic countdown animation** (3 → 2 → 1) with screen shake
- **Smooth reveal sequence** with product name and CTAs
- **Fully responsive** for mobile, tablet, and desktop
- **Accessible** with keyboard support, ARIA labels, and reduced motion support
- **60fps animations** optimized for performance

## File Structure

```
/
├── public/
│   ├── sounds/          # Audio files (see public/sounds/README.md)
│   └── svg/             # SVG icons (see public/svg/README.md)
├── src/
│   ├── index.html       # Main HTML file
│   ├── styles.css       # All styles and animations
│   └── main.js          # JavaScript logic and interactions
└── README.md            # This file
```

## Setup Instructions

1. **Add Sound Files**
   - Place audio files in `public/sounds/` directory
   - See `public/sounds/README.md` for required files and specifications
   - Files should be in both MP3 and OGG formats for browser compatibility

2. **Open the Website**
   - Open `src/index.html` in a web browser
   - Or serve via a local web server for best results:
     ```bash
     # Using Python
     cd src
     python -m http.server 8000
     
     # Using Node.js (http-server)
     npx http-server src -p 8000
     ```

3. **Test the Experience**
   - Click or tap "TAP TO LAUNCH" button
   - Or press Enter key
   - Watch the countdown animation
   - Experience the reveal sequence

## Technical Details

### Browser Support
- Modern browsers (Chrome, Firefox, Safari, Edge)
- Mobile browsers (iOS Safari, Chrome Mobile)
- AudioContext API for mobile audio compatibility

### Accessibility
- Keyboard navigation (Enter key to launch)
- ARIA labels and live regions
- Reduced motion support via `prefers-reduced-motion`
- Semantic HTML structure

### Performance
- CSS animations for 60fps performance
- Optimized rain animation with will-change
- Audio preloading for instant playback
- Efficient event handling

## Customization

### Colors
Edit CSS variables in `styles.css`:
```css
:root {
    --bg-dark: #0E1A14;
    --brand-green: #009832;
    --primary-green: #49e619;
}
```

### Rain Icons
Modify the `getSVGIcon()` method in `main.js` to add or change icons.

### Sound Volumes
Adjust volumes in `main.js`:
```javascript
this.sounds.ambient.volume = 0.3;  // Ambient sound
this.playSound('hover', 0.4);      // Hover sound
```

### Animation Timing
Modify delays and durations in `main.js`:
```javascript
await this.delay(500);  // Adjust timing
```

## Sound File Requirements

See `public/sounds/README.md` for complete specifications:
- ambient-hum.mp3/ogg (loopable background)
- hover-bleep.mp3/ogg (button hover)
- click.mp3/ogg (button click)
- countdown-beep.mp3/ogg (countdown numbers)
- launch-whoosh.mp3/ogg (launch moment)
- reveal-sweep.mp3/ogg (reveal animation)

## Browser Audio Policy

Audio will only play after user interaction (browser autoplay policy). The experience is designed to work with this constraint - sounds trigger on button hover/click.

## License

© 2024 eGovKT. Powered by Katsina State Government.



