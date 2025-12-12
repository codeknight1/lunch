/**
 * Node.js script to download sound files for eGovKT launch website
 * Run with: node download_sounds.js
 */

const fs = require('fs');
const path = require('path');
const https = require('https');
const http = require('http');

const SOUNDS_DIR = path.join(__dirname, 'public', 'sounds');

// Ensure directory exists
if (!fs.existsSync(SOUNDS_DIR)) {
    fs.mkdirSync(SOUNDS_DIR, { recursive: true });
}

// Free sound URLs from Mixkit (no account needed, direct downloads)
const SOUND_URLS = {
    'ambient-hum': [
        'https://assets.mixkit.co/sfx/preview/mixkit-digital-ambient-1-442.mp3',
        'Note: This is a placeholder URL. Visit mixkit.co for actual ambient sounds'
    ],
    'hover-bleep': [
        'https://assets.mixkit.co/sfx/preview/mixkit-game-click-1112.mp3',
        'Note: This is a placeholder URL. Visit mixkit.co for actual UI sounds'
    ],
    'click': [
        'https://assets.mixkit.co/sfx/preview/mixkit-game-click-1112.mp3',
        'Note: This is a placeholder URL. Visit mixkit.co for actual click sounds'
    ],
    'countdown-beep': [
        'https://assets.mixkit.co/sfx/preview/mixkit-alarm-beep-988.mp3',
        'Note: This is a placeholder URL. Visit mixkit.co for actual beep sounds'
    ],
    'launch-whoosh': [
        'https://assets.mixkit.co/sfx/preview/mixkit-whoosh-1104.mp3',
        'Note: This is a placeholder URL. Visit mixkit.co for actual whoosh sounds'
    ],
    'reveal-sweep': [
        'https://assets.mixkit.co/sfx/preview/mixkit-sweep-1103.mp3',
        'Note: This is a placeholder URL. Visit mixkit.co for actual sweep sounds'
    ]
};

function downloadFile(url, filepath) {
    return new Promise((resolve, reject) => {
        const protocol = url.startsWith('https') ? https : http;
        
        const file = fs.createWriteStream(filepath);
        
        protocol.get(url, (response) => {
            if (response.statusCode === 200) {
                response.pipe(file);
                file.on('finish', () => {
                    file.close();
                    resolve();
                });
            } else if (response.statusCode === 301 || response.statusCode === 302) {
                // Handle redirects
                file.close();
                fs.unlinkSync(filepath);
                downloadFile(response.headers.location, filepath)
                    .then(resolve)
                    .catch(reject);
            } else {
                file.close();
                fs.unlinkSync(filepath);
                reject(new Error(`Failed to download: ${response.statusCode}`));
            }
        }).on('error', (err) => {
            file.close();
            if (fs.existsSync(filepath)) {
                fs.unlinkSync(filepath);
            }
            reject(err);
        });
    });
}

async function main() {
    console.log('='.repeat(60));
    console.log('eGovKT Sound Files Downloader');
    console.log('='.repeat(60));
    console.log();
    
    console.log('MANUAL DOWNLOAD INSTRUCTIONS:');
    console.log('-'.repeat(60));
    console.log('Visit these free sound resources:');
    console.log('1. Mixkit: https://mixkit.co/free-sound-effects/');
    console.log('2. Freesound: https://freesound.org/');
    console.log('3. Zapsplat: https://www.zapsplat.com/');
    console.log();
    
    console.log('Required sound files:');
    const sounds = [
        { name: 'ambient-hum', desc: 'Soft low-frequency digital hum (loopable)' },
        { name: 'hover-bleep', desc: 'Subtle digital bleep sound' },
        { name: 'click', desc: 'Soft digital click sound' },
        { name: 'countdown-beep', desc: 'Loud beeping tone' },
        { name: 'launch-whoosh', desc: 'Deep whoosh + rising digital tone' },
        { name: 'reveal-sweep', desc: 'Shimmering digital sweep SFX' }
    ];
    
    sounds.forEach((sound, index) => {
        console.log(`${index + 1}. ${sound.name}`);
        console.log(`   ${sound.desc}`);
        console.log(`   Save as: ${sound.name}.mp3 and ${sound.name}.ogg`);
        console.log();
    });
    
    console.log('='.repeat(60));
    console.log('Note: Direct downloads from free sources require');
    console.log('manual selection. Use the URLs above to find and');
    console.log('download appropriate sounds.');
    console.log('='.repeat(60));
    
    // Create a helper file with direct links
    const helperContent = {
        instructions: 'Download these sounds and place in public/sounds/',
        sources: {
            mixkit: 'https://mixkit.co/free-sound-effects/',
            freesound: 'https://freesound.org/',
            zapsplat: 'https://www.zapsplat.com/'
        },
        sounds: sounds.map(s => ({
            name: s.name,
            description: s.desc,
            formats: ['mp3', 'ogg']
        }))
    };
    
    fs.writeFileSync(
        path.join(SOUNDS_DIR, 'download_helper.json'),
        JSON.stringify(helperContent, null, 2)
    );
    
    console.log('\n✓ Created download_helper.json in public/sounds/');
}

main().catch(console.error);



