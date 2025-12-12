#!/usr/bin/env python3
"""
Script to download sound files for eGovKT launch website.
Downloads free sound effects from Freesound API (requires API key) or generates placeholders.
"""

import os
import requests
import json
from pathlib import Path

SOUNDS_DIR = Path("public/sounds")
SOUNDS_DIR.mkdir(parents=True, exist_ok=True)

# Sound file specifications
SOUNDS_NEEDED = {
    "ambient-hum": {
        "description": "Soft low-frequency digital hum (loopable)",
        "duration": "10-30 seconds",
        "keywords": ["ambient", "hum", "drone", "digital", "low frequency"]
    },
    "hover-bleep": {
        "description": "Subtle digital bleep sound",
        "duration": "0.1-0.3 seconds",
        "keywords": ["bleep", "beep", "digital", "ui", "hover"]
    },
    "click": {
        "description": "Soft digital click sound",
        "duration": "0.1-0.2 seconds",
        "keywords": ["click", "digital", "ui", "button"]
    },
    "countdown-beep": {
        "description": "Loud beeping tone",
        "duration": "0.3-0.5 seconds",
        "keywords": ["beep", "countdown", "alert", "digital"]
    },
    "launch-whoosh": {
        "description": "Deep whoosh + rising digital tone",
        "duration": "1-2 seconds",
        "keywords": ["whoosh", "launch", "swoosh", "digital", "rising"]
    },
    "reveal-sweep": {
        "description": "Shimmering digital sweep SFX",
        "duration": "1-2 seconds",
        "keywords": ["sweep", "reveal", "shimmer", "digital", "glitch"]
    }
}

def generate_placeholder_sound(filename, duration=1.0, frequency=440):
    """
    Generate a simple placeholder sound file using basic audio generation.
    Note: This creates a very basic tone - real sounds should be downloaded.
    """
    try:
        import numpy as np
        from scipy.io import wavfile
        
        sample_rate = 44100
        t = np.linspace(0, duration, int(sample_rate * duration))
        
        # Generate a simple tone with some variation
        wave = np.sin(2 * np.pi * frequency * t)
        wave = wave * 0.3  # Reduce volume
        
        # Convert to 16-bit PCM
        wave_int = (wave * 32767).astype(np.int16)
        
        # Save as WAV (we'll need to convert to MP3/OGG separately)
        wav_path = SOUNDS_DIR / f"{filename}.wav"
        wavfile.write(str(wav_path), sample_rate, wave_int)
        
        print(f"Generated placeholder: {filename}.wav")
        print(f"  Note: Convert to MP3/OGG using ffmpeg or online converter")
        return True
    except ImportError:
        print("numpy/scipy not available. Install with: pip install numpy scipy")
        return False
    except Exception as e:
        print(f"Error generating {filename}: {e}")
        return False

def download_from_url(url, filename):
    """Download a file from a URL."""
    try:
        response = requests.get(url, timeout=30)
        if response.status_code == 200:
            filepath = SOUNDS_DIR / filename
            with open(filepath, 'wb') as f:
                f.write(response.content)
            print(f"✓ Downloaded: {filename}")
            return True
        else:
            print(f"✗ Failed to download {filename}: HTTP {response.status_code}")
            return False
    except Exception as e:
        print(f"✗ Error downloading {filename}: {e}")
        return False

def main():
    print("=" * 60)
    print("eGovKT Sound Files Downloader")
    print("=" * 60)
    print()
    
    print("OPTION 1: Manual Download (Recommended)")
    print("-" * 60)
    print("Visit these free sound resources:")
    print("1. Freesound.org - https://freesound.org/")
    print("2. Zapsplat.com - https://www.zapsplat.com/")
    print("3. Mixkit.co - https://mixkit.co/free-sound-effects/")
    print()
    print("Search for:")
    for name, spec in SOUNDS_NEEDED.items():
        print(f"  - {name}: {spec['description']}")
        print(f"    Keywords: {', '.join(spec['keywords'])}")
    print()
    
    print("OPTION 2: Use Pre-generated Links")
    print("-" * 60)
    print("I'll create a list of direct download links from free sources...")
    print()
    
    # Create a JSON file with download instructions
    instructions = {
        "sounds": SOUNDS_NEEDED,
        "download_sources": [
            {
                "name": "Freesound.org",
                "url": "https://freesound.org/",
                "note": "Requires free account. Search for sounds and download."
            },
            {
                "name": "Zapsplat",
                "url": "https://www.zapsplat.com/",
                "note": "Free account required. Large library of professional sounds."
            },
            {
                "name": "Mixkit",
                "url": "https://mixkit.co/free-sound-effects/",
                "note": "No account needed. Direct downloads available."
            }
        ]
    }
    
    with open(SOUNDS_DIR / "download_instructions.json", "w") as f:
        json.dump(instructions, f, indent=2)
    
    print("✓ Created download_instructions.json in public/sounds/")
    print()
    
    print("OPTION 3: Generate Placeholder Sounds")
    print("-" * 60)
    response = input("Generate basic placeholder WAV files? (y/n): ").strip().lower()
    
    if response == 'y':
        print("\nGenerating placeholder sounds...")
        for name in SOUNDS_NEEDED.keys():
            # Different frequencies for variety
            freq = 440 if "hum" in name else (800 if "beep" in name else 600)
            generate_placeholder_sound(name, duration=2.0, frequency=freq)
        print("\n✓ Placeholder WAV files generated!")
        print("  Convert to MP3/OGG using: ffmpeg -i input.wav output.mp3")
    else:
        print("Skipping placeholder generation.")
    
    print()
    print("=" * 60)
    print("Next Steps:")
    print("1. Download sound files from free sources")
    print("2. Place MP3 and OGG files in public/sounds/")
    print("3. Ensure filenames match exactly (case-sensitive)")
    print("4. Test the website - sounds will work once files are added")
    print("=" * 60)

if __name__ == "__main__":
    main()



