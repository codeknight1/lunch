# SVG Icons

The rain animation uses inline SVG icons. The icons are already embedded in `main.js` via the `getSVGIcon()` method.

## Current Icons

The following tech icons are included:
- Phone
- Laptop
- Cloud
- Server
- Database
- Shield
- Network
- Security
- Data
- Compute

## Customization

To add or modify icons:

1. Edit the `getSVGIcon()` method in `src/main.js`
2. Add new icon types to the `iconTypes` array in `setupRain()`
3. Ensure SVG viewBox is set to "0 0 24 24" for consistency
4. Icons should use `fill="currentColor"` to inherit the green color

## Icon Design Guidelines

- Keep icons simple and recognizable
- Use single-color fills (currentColor)
- Maintain 24x24 viewBox for consistency
- Ensure icons are visible at small sizes (20-60px)
- Consider adding slight rotation variations in the rain animation



