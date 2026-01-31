# 🧘 Neville Goddard Meditation App

An iOS app that guides users through personalized SATS (State Akin To Sleep) meditations based on Neville Goddard's "wish fulfilled" visualization technique.

![iOS 17+](https://img.shields.io/badge/iOS-17%2B-blue)
![Swift 5.9+](https://img.shields.io/badge/Swift-5.9%2B-orange)
![SwiftUI](https://img.shields.io/badge/UI-SwiftUI-green)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow)

## ✨ Features

- **🎨 Custom Scene Builder** - Multi-step form guides users through creating first-person visualizations
- **🧘 Guided SATS Meditation** - Full meditation flow with relaxation, visualization loops, and closing
- **🗣️ Text-to-Speech Narration** - Generates natural first-person script from user's custom scene
- **🎵 Background Audio** - Binaural theta waves + ambient sounds (ocean/rain)
- **💾 SwiftData Persistence** - All visualizations saved automatically
- **📚 Teaching Section** - 5 lessons about Neville Goddard's technique
- **⚙️ Customizable Settings** - Audio levels, loop count, voice speed

## 🎯 What is Neville Goddard's Technique?

> "Assume the feeling of the wish fulfilled." - Neville Goddard

Neville Goddard (1905-1972) taught that **imagination creates reality**. His method involves:

1. **SATS** - Enter a drowsy "State Akin To Sleep" (theta brainwave state)
2. **First-Person Scene** - Experience your desire as already fulfilled (not trying to get it)
3. **Sensory Vividness** - Engage all 5 senses (touch, sight, sound, smell, taste)
4. **Feeling is the Secret** - The emotion of already having it manifests
5. **Repetition** - Loop the scene until it feels natural

This app automates the structure while guiding users through proper technique.

## 📱 Screenshots

*(Coming soon - app is complete, just needs to be built in Xcode)*

## 🚀 Getting Started

### Prerequisites

- macOS with Xcode 15.0+
- iOS 17.0+ SDK
- iPhone or iPad (physical device or simulator)

### Build Instructions

1. **Clone the repository**
```bash
git clone https://github.com/YOUR_USERNAME/neville-meditation-app.git
cd neville-meditation-app
```

2. **Open in Xcode**
```bash
# Create new Xcode project:
# File → New → Project → iOS App
# Product Name: NevilleMeditation
# Interface: SwiftUI
# Storage: SwiftData
# Bundle ID: com.gauntlet.nevillemeditation
```

3. **Import source files**
- Drag `NevilleMeditation/` folder into Xcode
- Check "Copy items if needed"
- Ensure target membership is set

4. **Build and Run**
```bash
# In Xcode: Cmd+R
# Or via command line:
xcodebuild -scheme NevilleMeditation -destination 'platform=iOS Simulator,name=iPhone 15 Pro'
```

See [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md) for detailed setup guide.

### Audio Files (Optional)

The app works with TTS-only, but for the full experience, add these audio files to `Resources/Audio/`:

- `binaural_theta.mp3` - Theta wave binaural beats (4-8 Hz)
- `ambient_ocean.mp3` - Ocean sounds
- `ambient_rain.mp3` - Rain sounds
- `chime_end.mp3` - End bell

**Sources**: mynoise.net, freesound.org, YouTube Audio Library

## 🏗️ Architecture

**Tech Stack**:
- **SwiftUI** - Modern iOS UI framework
- **SwiftData** - Apple's Core Data successor (iOS 17+)
- **AVFoundation** - Text-to-Speech + Audio playback
- **Combine** - Reactive state management

**Pattern**: MVVM with Services Layer

```
NevilleMeditation/
├── Models/              # SwiftData models (Visualization, Session, Settings)
├── Views/               # SwiftUI views (Scene Builder, Player, Library)
├── Services/            # Business logic (TTS, Audio, MeditationEngine)
├── ViewModels/          # View state management
└── Resources/           # Audio files, teaching content
```

## 📖 Documentation

- [PRD.md](PRD.md) - Complete product requirements
- [IMPLEMENTATION.md](IMPLEMENTATION.md) - Technical architecture
- [NEVILLE-TECHNIQUE.md](NEVILLE-TECHNIQUE.md) - Philosophy guide
- [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md) - Step-by-step setup
- [APP_COMPLETE.md](APP_COMPLETE.md) - Completion summary

## 🎓 How It Works

### 1. Create a Visualization

6-step guided form:
1. **Desire** - What do you want?
2. **Location** - Where are you when it's fulfilled?
3. **Action** - What are you doing? (implies success)
4. **Sensory Details** - Touch, sight, sound, smell, taste
5. **Emotion** - How do you feel? What thought crosses your mind?
6. **Review** - Preview script, then save

### 2. Meditate

Tap any visualization to start meditation:

1. **Relaxation Phase** (2 min) - Guided body scan, enter SATS
2. **Transition** - "Now imagine as vividly as possible..."
3. **Visualization Loops** (3-5x) - Your custom scene with voice fade
4. **Closing** - Gentle return, affirmation

Background audio: Binaural theta waves + ambient sounds

### 3. Track Progress

- Completion counts
- Last practiced dates
- Mark as manifested when complete
- View session history

## 🎨 UI Highlights

**Design Philosophy**: Calm, minimal, meditation-focused

- **Color Scheme**: Indigo, purple, deep blues
- **Typography**: System font (San Francisco)
- **Meditation Player**: Full-screen gradient (indigo → purple → black)
- **Navigation**: Tab-based (Library, Learn, Settings)

## 🧩 Key Components

### ScriptGenerator

Converts `Visualization` model → natural spoken narration:

```swift
let script = ScriptGenerator().generate(from: visualization)
// Returns: MeditationScript with relaxation, transition, visualization, closing
```

### MeditationEngine

Orchestrates full meditation flow:

```swift
await engine.start(visualization: viz, settings: settings)
// 1. Plays background audio (binaural + ambient)
// 2. TTS narrates relaxation phase
// 3. Loops visualization scene 3-5x with voice fade
// 4. Closing affirmation
// 5. Fade out audio
```

### SwiftData Models

```swift
@Model
class Visualization {
    var desire: String
    var location: String
    var action: String
    var touchDetails: [String]
    var sightDetails: [String]
    // ... sensory details, emotions, metadata
}
```

## 🌟 Example Visualizations

**Moving to Austin**:
- Desire: "Move to Austin"
- Location: "My new home in Austin"
- Action: "Unlocking my front door for the first time"
- Touch: Heavy keys, smooth doorknob
- Sight: Furniture, sunlight streaming in
- Sound: Keys jingling, door creaking
- Smell: Fresh paint, new carpet
- Emotion: Relief, excitement, gratitude
- Thought: "I'm finally home"

**Transatlantic Cruise** (Neville's famous example):
- Desire: "Take a cruise to Barbados"
- Location: "On the deck of the cruise ship"
- Action: "Holding the ship's railing and gazing at the ocean"
- Touch: Cool steel railing, warm breeze
- Sight: Endless ocean, white foam, seagulls
- Sound: Waves splashing, wind whistling
- Smell: Salt air, ocean spray
- Emotion: Freedom, joy, adventure
- Thought: "I remember when I wanted this cruise... and here I am!"

## 🚧 Roadmap

### MVP (Complete ✅)
- [x] Scene builder (multi-step form)
- [x] Meditation engine (TTS + audio)
- [x] SwiftData persistence
- [x] Teaching content
- [x] Settings

### Future Enhancements
- [ ] Apple Watch companion app
- [ ] Siri Shortcuts ("Start my meditation")
- [ ] HealthKit sleep tracking integration
- [ ] Export meditation as MP3
- [ ] Community success stories
- [ ] Daily reminders (push notifications)
- [ ] Advanced analytics (streak tracking, completion rates)
- [ ] Premium voices (ElevenLabs integration)

## 🤝 Contributing

Contributions welcome! Please:

1. Fork the repo
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

MIT License - see [LICENSE](LICENSE) for details.

## 🙏 Credits

- **Philosophy**: Neville Goddard (1905-1972)
- **Development**: Built by Clawdbot AI
- **Inspiration**: r/NevilleGoddard community (700k+ members)

## 🔗 Resources

- [Neville Goddard Archive](https://nevillegoddardarchive.com/) - Free lectures & books
- [r/NevilleGoddard](https://reddit.com/r/NevilleGoddard) - Active community
- [Feeling Is The Secret](https://www.feelingisthesecret.org/) - Classic book

## 💬 Contact

Questions? Issues? Ideas?
- Open an issue on GitHub
- Join the discussion on r/NevilleGoddard
- Tweet about it (we'd love to see your success stories!)

---

**"Assume the feeling of the wish fulfilled."** - Neville Goddard

Built with intention 🚀
