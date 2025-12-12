class LaunchExperience {
    constructor() {
        this.audioContext = null;
        this.sounds = {};
        this.rainIcons = [];
        this.isInitialized = false;
        this.isCountdownActive = false;
        this.isRevealed = false;
        
        this.init();
    }

    init() {
        this.setupAudio();
        this.setupRain();
        this.setupLaunchButton();
        this.setupKeyboard();
        this.preloadSounds();
    }

    setupAudio() {
        try {
            this.audioContext = new (window.AudioContext || window.webkitAudioContext)();
        } catch (e) {
            console.warn('AudioContext not supported:', e);
        }

        this.sounds = {
            ambient: document.getElementById('audio-ambient'),
            hover: document.getElementById('audio-hover'),
            click: document.getElementById('audio-click'),
            countdown: document.getElementById('audio-countdown'),
            launch: document.getElementById('audio-launch'),
            reveal: document.getElementById('audio-reveal')
        };

        Object.values(this.sounds).forEach(audio => {
            if (audio) {
                audio.volume = 0.7;
            }
        });

        if (this.sounds.ambient) {
            this.sounds.ambient.volume = 0.3;
        }
    }

    async preloadSounds() {
        const soundPromises = Object.values(this.sounds)
            .filter(audio => audio)
            .map(audio => {
                return new Promise((resolve) => {
                    audio.addEventListener('canplaythrough', resolve, { once: true });
                    audio.addEventListener('error', resolve, { once: true });
                    audio.load();
                });
            });

        await Promise.all(soundPromises);
    }

    playSound(soundName, volume = 0.7) {
        const sound = this.sounds[soundName];
        if (!sound) return;

        if (this.audioContext && this.audioContext.state === 'suspended') {
            this.audioContext.resume();
        }

        try {
            sound.currentTime = 0;
            sound.volume = volume;
            const playPromise = sound.play();
            
            if (playPromise !== undefined) {
                playPromise.catch(error => {
                    console.warn(`Could not play ${soundName}:`, error);
                });
            }
        } catch (e) {
            console.warn(`Error playing ${soundName}:`, e);
        }
    }

    setupRain() {
        const container = document.getElementById('rain-container');
        if (!container) return;

        const iconTypes = [
            'phone', 'laptop', 'cloud', 'server', 'database', 
            'shield', 'network', 'security', 'data', 'compute'
        ];

        const createRainIcon = () => {
            const icon = document.createElement('div');
            icon.className = 'rain-icon';
            
            const randomType = iconTypes[Math.floor(Math.random() * iconTypes.length)];
            const isPrimary = Math.random() > 0.6;
            
            if (isPrimary) {
                icon.classList.add('primary');
            }

            const svg = this.getSVGIcon(randomType);
            icon.innerHTML = svg;

            const size = Math.random() * 40 + 20;
            icon.style.width = `${size}px`;
            icon.style.height = `${size}px`;
            icon.style.left = `${Math.random() * 100}%`;
            icon.style.top = '-50px';
            
            const rotation = (Math.random() - 0.5) * 30;
            icon.style.transform = `rotate(${rotation}deg)`;
            
            const duration = Math.random() * 8 + 7;
            const delay = Math.random() * 2;
            
            icon.style.animation = `rain-fall ${duration}s linear ${delay}s infinite`;
            
            container.appendChild(icon);
            this.rainIcons.push(icon);

            setTimeout(() => {
                if (icon.parentNode) {
                    icon.remove();
                    const index = this.rainIcons.indexOf(icon);
                    if (index > -1) {
                        this.rainIcons.splice(index, 1);
                    }
                }
            }, (duration + delay) * 1000);
        };

        const addKeyframes = () => {
            if (!document.getElementById('rain-keyframes')) {
                const style = document.createElement('style');
                style.id = 'rain-keyframes';
                style.textContent = `
                    @keyframes rain-fall {
                        0% {
                            transform: translateY(-10vh) rotate(var(--rotation, 0deg));
                            opacity: 0;
                        }
                        10% {
                            opacity: 0.4;
                        }
                        90% {
                            opacity: 0.4;
                        }
                        100% {
                            transform: translateY(110vh) rotate(var(--rotation, 0deg));
                            opacity: 0;
                        }
                    }
                `;
                document.head.appendChild(style);
            }
        };

        addKeyframes();

        for (let i = 0; i < 30; i++) {
            setTimeout(() => createRainIcon(), i * 200);
        }

        setInterval(() => {
            if (this.rainIcons.length < 30 && !this.isCountdownActive) {
                createRainIcon();
            }
        }, 500);
    }

    getSVGIcon(type) {
        const icons = {
            phone: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M17 1.01L7 1c-1.1 0-2 .9-2 2v18c0 1.1.9 2 2 2h10c1.1 0 2-.9 2-2V3c0-1.1-.9-1.99-2-1.99zM17 19H7V5h10v14z"/></svg>',
            laptop: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M20 18c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2H4c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2H0v2h24v-2h-4zM4 6h16v10H4V6z"/></svg>',
            cloud: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M19.36 10.04C18.67 6.59 15.64 4 12 4 9.11 4 6.6 5.64 5.35 8.04 2.34 8.36 0 10.91 0 14c0 3.31 2.69 6 6 6h13c2.76 0 5-2.24 5-5 0-2.64-2.05-4.78-4.64-4.96z"/></svg>',
            server: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M20 6H4c-1.1 0-2 .9-2 2v8c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V8c0-1.1-.9-2-2-2zm0 10H4V8h16v8z"/><path d="M6 15h2v2H6zm4 0h8v2h-8z"/></svg>',
            database: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 3C7.58 3 4 4.79 4 7s3.58 4 8 4 8-1.79 8-4-3.58-4-8-4zM4 9c0 2.21 3.58 4 8 4s8-1.79 8-4V7c0 2.21-3.58 4-8 4S4 9.21 4 7v2zm0 5c0 2.21 3.58 4 8 4s8-1.79 8-4v-2c0 2.21-3.58 4-8 4s-8-1.79-8-4v2zm0 5c0 2.21 3.58 4 8 4s8-1.79 8-4v-2c0 2.21-3.58 4-8 4s-8-1.79-8-4v2z"/></svg>',
            shield: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 1L3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4z"/></svg>',
            network: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M1 9l2 2c4.97-4.97 13.03-4.97 18 0l2-2C16.93 2.93 7.07 2.93 1 9zm8 8l3 3 3-3c-1.65-1.66-4.34-1.66-6 0zm-4-4l2 2c2.76-2.76 7.24-2.76 10 0l2-2c-4.01-4.01-10.99-4.01-15 0z"/></svg>',
            security: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 1L3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4zm0 10.99h7c-.53 4.12-3.28 7.79-7 8.94V12H5V6.3l7-3.11v8.8z"/></svg>',
            data: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M3 13h8V3H3v10zm0 8h8v-6H3v6zm10 0h8V11h-8v10zm0-18v6h8V3h-8z"/></svg>',
            compute: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M20 6H4c-1.1 0-2 .9-2 2v8c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V8c0-1.1-.9-2-2-2zm0 10H4V8h16v8z"/></svg>'
        };

        return icons[type] || icons.phone;
    }

    pauseRain() {
        this.rainIcons.forEach(icon => {
            icon.style.animationPlayState = 'paused';
        });
    }

    resumeRain() {
        this.rainIcons.forEach(icon => {
            icon.style.animationPlayState = 'running';
        });
    }

    setupLaunchButton() {
        const button = document.getElementById('launch-button');
        if (!button) return;

        const startAmbientOnInteraction = () => {
            if (!this.isInitialized) {
                this.playSound('ambient', 0.3);
                this.isInitialized = true;
            }
        };

        button.addEventListener('mouseenter', () => {
            startAmbientOnInteraction();
            if (!this.isCountdownActive && !this.isRevealed) {
                this.playSound('hover', 0.4);
            }
        });

        button.addEventListener('click', () => {
            startAmbientOnInteraction();
            if (!this.isCountdownActive && !this.isRevealed) {
                this.startCountdown();
            }
        });

        button.addEventListener('touchstart', (e) => {
            e.preventDefault();
            startAmbientOnInteraction();
            if (!this.isCountdownActive && !this.isRevealed) {
                this.startCountdown();
            }
        });

        document.addEventListener('keydown', (e) => {
            if (e.key === 'Enter' || e.key === ' ') {
                startAmbientOnInteraction();
            }
        });
    }

    setupKeyboard() {
        document.addEventListener('keydown', (e) => {
            if (e.key === 'Enter' && !this.isCountdownActive && !this.isRevealed) {
                const button = document.getElementById('launch-button');
                if (button) {
                    button.focus();
                    this.startCountdown();
                }
            }
        });
    }

    async startCountdown() {
        if (this.isCountdownActive) return;
        
        this.isCountdownActive = true;
        this.playSound('click', 0.6);

        const launchScreen = document.getElementById('launch-screen');
        const launchButton = document.getElementById('launch-button');
        const countdownScreen = document.getElementById('countdown-screen');

        if (launchButton) {
            launchButton.classList.add('hidden');
        }

        if (launchScreen) {
            launchScreen.classList.add('hidden');
        }

        if (countdownScreen) {
            countdownScreen.classList.add('active', 'shake');
        }

        this.pauseRain();

        await this.delay(100);

        await this.showCountdownNumber(3);
        await this.delay(200);
        await this.showCountdownNumber(2);
        await this.delay(200);
        await this.showCountdownNumber(1);
        await this.delay(500);

        this.triggerReveal();
    }

    async showCountdownNumber(num) {
        const element = document.getElementById(`countdown-${num}`);
        if (!element) return;

        this.playSound('countdown', 0.8);
        element.classList.add('active');

        await this.delay(1000);
        element.classList.remove('active');
    }

    async triggerReveal() {
        const countdownScreen = document.getElementById('countdown-screen');
        const revealScreen = document.getElementById('reveal-screen');

        if (countdownScreen) {
            countdownScreen.classList.remove('active', 'shake');
        }

        this.playSound('launch', 0.9);
        await this.delay(300);
        this.playSound('reveal', 0.7);

        if (revealScreen) {
            revealScreen.classList.add('active');
        }

        this.isRevealed = true;

        await this.delay(500);
        this.resumeRain();
    }

    delay(ms) {
        return new Promise(resolve => setTimeout(resolve, ms));
    }
}

if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', () => {
        new LaunchExperience();
    });
} else {
    new LaunchExperience();
}

