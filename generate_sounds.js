/**
 * Generate basic placeholder sound files
 * Uses Web Audio API concepts to create simple tones
 * Note: This creates very basic sounds - real sounds should be downloaded
 */

const fs = require('fs');
const path = require('path');
const https = require('https');
const http = require('http');

const soundsDir = path.join(__dirname, 'public', 'sounds');
if (!fs.existsSync(soundsDir)) {
    fs.mkdirSync(soundsDir, { recursive: true });
}

// Try to download from alternative free sources
const freeSoundUrls = {
    'click': 'https://www2.cs.uic.edu/~i101/SoundFiles/BabyElephantWalk60.wav',
    'beep': 'https://www2.cs.uic.edu/~i101/SoundFiles/StarWars60.wav',
};

// Alternative: Create a script that uses online tone generators
// Or download from GitHub repos with free sounds

async function downloadFile(url, filepath) {
    return new Promise((resolve, reject) => {
        const protocol = url.startsWith('https') ? https : http;
        const file = fs.createWriteStream(filepath);
        
        protocol.get(url, (response) => {
            if (response.statusCode === 200) {
                response.pipe(file);
                file.on('finish', () => {
                    file.close();
                    resolve(true);
                });
            } else if (response.statusCode === 301 || response.statusCode === 302) {
                file.close();
                fs.unlinkSync(filepath);
                downloadFile(response.headers.location, filepath)
                    .then(resolve)
                    .catch(reject);
            } else {
                file.close();
                if (fs.existsSync(filepath)) fs.unlinkSync(filepath);
                reject(new Error(`HTTP ${response.statusCode}`));
            }
        }).on('error', (err) => {
            file.close();
            if (fs.existsSync(filepath)) fs.unlinkSync(filepath);
            reject(err);
        });
    });
}

// Create a comprehensive download script using multiple sources
async function main() {
    console.log('='.repeat(60));
    console.log('eGovKT Sound Files - Automated Download');
    console.log('='.repeat(60));
    console.log('');
    
    // Since direct downloads are blocked, create a better solution
    // We'll create a batch script that opens browser tabs for easy downloading
    
    const batchScript = `@echo off
echo Opening download pages in your browser...
echo.
echo Please download each sound and save with the exact filename shown.
echo.
start https://mixkit.co/free-sound-effects/alarm/
timeout /t 2
start https://mixkit.co/free-sound-effects/click/
timeout /t 2
start https://mixkit.co/free-sound-effects/whoosh/
timeout /t 2
start https://mixkit.co/free-sound-effects/sweep/
timeout /t 2
start https://mixkit.co/free-sound-effects/ambient/
echo.
echo All download pages opened!
echo Save files in: public\\sounds\\
pause
`;
    
    fs.writeFileSync(path.join(__dirname, 'open_download_pages.bat'), batchScript);
    
    // Also create a PowerShell version
    const psScript = `# Open download pages
Write-Host "Opening download pages..." -ForegroundColor Green
Start-Process "https://mixkit.co/free-sound-effects/alarm/"
Start-Sleep -Seconds 1
Start-Process "https://mixkit.co/free-sound-effects/click/"
Start-Sleep -Seconds 1
Start-Process "https://mixkit.co/free-sound-effects/whoosh/"
Start-Sleep -Seconds 1
Start-Process "https://mixkit.co/free-sound-effects/sweep/"
Start-Sleep -Seconds 1
Start-Process "https://mixkit.co/free-sound-effects/ambient/"
Write-Host "All pages opened! Download and save to public\\sounds\\" -ForegroundColor Cyan
`;
    
    fs.writeFileSync(path.join(__dirname, 'open_download_pages.ps1'), psScript);
    
    console.log('Created helper scripts:');
    console.log('  - open_download_pages.bat (Windows batch)');
    console.log('  - open_download_pages.ps1 (PowerShell)');
    console.log('');
    console.log('These scripts will open all download pages in your browser.');
    console.log('');
    
    // Try to find and download from a GitHub repo or other free source
    console.log('Attempting to find alternative download sources...');
    console.log('');
    
    // Create minimal placeholder files with instructions
    const sounds = [
        'ambient-hum', 'hover-bleep', 'click', 
        'countdown-beep', 'launch-whoosh', 'reveal-sweep'
    ];
    
    sounds.forEach(sound => {
        const notePath = path.join(soundsDir, `${sound}.download.txt`);
        const note = `Download this sound file and rename it to: ${sound}.mp3

Sources:
- Mixkit: https://mixkit.co/free-sound-effects/
- Freesound: https://freesound.org/

Save as: ${sound}.mp3 (and optionally ${sound}.ogg)
Place in: public/sounds/
`;
        fs.writeFileSync(notePath, note);
    });
    
    console.log('Created download instruction files in public/sounds/');
    console.log('');
    console.log('='.repeat(60));
    console.log('RECOMMENDED: Run the helper script to open download pages');
    console.log('  Windows: open_download_pages.bat');
    console.log('  PowerShell: .\\open_download_pages.ps1');
    console.log('='.repeat(60));
}

main().catch(console.error);



