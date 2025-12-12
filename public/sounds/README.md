# Sound Files

This directory should contain the following audio files for the eGovKT launch experience:

## Required Sound Files

1. **ambient-hum.mp3** / **ambient-hum.ogg**
   - Description: Soft low-frequency digital hum (loopable)
   - Duration: 10-30 seconds (will loop)
   - Format: MP3 and OGG for browser compatibility
   - Volume: Low (30% in code)
   - Usage: Background ambient sound that plays continuously

2. **hover-bleep.mp3** / **hover-bleep.ogg**
   - Description: Subtle digital bleep sound
   - Duration: 0.1-0.3 seconds
   - Format: MP3 and OGG
   - Volume: Low (40% in code)
   - Usage: Plays when user hovers over "Tap to Launch" button

3. **click.mp3** / **click.ogg**
   - Description: Soft digital click sound
   - Duration: 0.1-0.2 seconds
   - Format: MP3 and OGG
   - Volume: Medium (60% in code)
   - Usage: Plays when "Tap to Launch" button is clicked

4. **countdown-beep.mp3** / **countdown-beep.ogg**
   - Description: Loud beeping tone
   - Duration: 0.3-0.5 seconds
   - Format: MP3 and OGG
   - Volume: High (80% in code)
   - Usage: Plays for each countdown number (3, 2, 1)

5. **launch-whoosh.mp3** / **launch-whoosh.ogg**
   - Description: Deep whoosh + rising digital tone
   - Duration: 1-2 seconds
   - Format: MP3 and OGG
   - Volume: High (90% in code)
   - Usage: Plays when countdown completes and launch begins

6. **reveal-sweep.mp3** / **reveal-sweep.ogg**
   - Description: Shimmering digital sweep SFX
   - Duration: 1-2 seconds
   - Format: MP3 and OGG
   - Volume: Medium (70% in code)
   - Usage: Plays during the reveal animation

## Recommended Sources

- **Freesound.org**: Free sound effects with Creative Commons licenses
- **Zapsplat.com**: Professional sound effects library
- **Adobe Stock Audio**: High-quality paid sound effects
- **AudioJungle**: Premium sound effects marketplace

## Matrix-Inspired Sound Design Tips

For a Matrix-inspired vibe, consider:
- Low-frequency rumbles and digital glitches
- Metallic, synthetic tones
- Reverb and delay effects
- Pitch-shifted electronic sounds
- Layered digital textures

## File Naming

Ensure files are named exactly as listed above. The code looks for both MP3 and OGG formats for maximum browser compatibility.

## Testing

After adding sound files:
1. Test in multiple browsers (Chrome, Firefox, Safari, Edge)
2. Test on mobile devices (iOS and Android)
3. Verify audio plays only after user interaction
4. Check volume levels are appropriate
5. Ensure ambient sound loops smoothly



