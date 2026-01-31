# Neville Goddard Visualization Meditation App

An iOS app that guides users through personalized visualization meditations based on Neville Goddard's "wish fulfilled" technique.

## Core Concept

Neville Goddard taught that **feeling is the secret** - experiencing your desire as already fulfilled, in first-person, with rich sensory detail, from a drowsy "State Akin To Sleep" (SATS).

This app makes it easy to:
1. **Build** a custom visualization scene (where you are when your desire is fulfilled)
2. **Experience** it through guided SATS meditation (voice narration + binaural beats)
3. **Repeat** nightly until it feels natural and inevitable

## Key Features

### ✨ Custom Scene Builder
- What do you want?
- Where are you when it's fulfilled?
- What action implies success?
- Sensory details (touch, sight, sound, smell, taste)
- Emotional state and inner dialogue

### 🧘 Guided SATS Meditation
- Body scan relaxation (enter drowsy state)
- Voice-narrated visualization (your custom scene)
- Loop 3-5 times with gradual voice fade
- Binaural theta waves + ambient sounds
- 10-15 minute sessions

### 📚 Teaching Section
- Neville Goddard's core principles
- How to craft effective scenes
- Common mistakes to avoid
- Success stories and examples

### 📖 Scene Library
- Save unlimited visualizations
- Track practice frequency
- Mark as manifested when complete
- Edit and refine anytime

## Tech Stack

- **SwiftUI** - Modern iOS UI
- **AVFoundation** - Audio playback & Text-to-Speech
- **CoreData** - Local persistence
- **iOS 17+** - Latest Swift features

## Project Status

🚧 **In Development** - MVP Phase

Current progress:
- [x] PRD complete
- [x] Technical design complete
- [ ] Xcode project setup
- [ ] Core data models
- [ ] Scene builder UI
- [ ] Meditation engine
- [ ] Audio integration
- [ ] Testing

## Quick Start (Development)

```bash
# Clone repo
git clone <repo-url>
cd neville-meditation-app

# Open in Xcode
open NevilleMeditation.xcodeproj

# Build and run
# Cmd+R in Xcode
```

## File Structure

See `IMPLEMENTATION.md` for detailed architecture.

```
NevilleMeditation/
├── Models/           # Data models (Visualization, Session)
├── Views/            # SwiftUI views
├── Services/         # Business logic (TTS, Audio, Storage)
├── ViewModels/       # View state management
├── Resources/        # Audio files, teaching content
└── Persistence/      # CoreData schema
```

## Roadmap

### MVP (4 weeks)
- Scene builder (text-based)
- Basic TTS meditation
- CoreData storage
- Teaching content

### Enhancement (4 weeks)
- UI polish
- Multiple ambient sounds
- Daily reminders
- Journal feature

### Advanced (4 weeks)
- Apple Watch app
- Siri Shortcuts
- HealthKit integration
- Export audio

## Philosophy

This app is built on Neville Goddard's core teachings:

> **"Assume the feeling of the wish fulfilled and observe the route that your attention follows."**

The app enforces best practices:
- ✅ First-person perspective (not watching yourself)
- ✅ Present tense (it's happening NOW)
- ✅ Sensory rich (all 5 senses engaged)
- ✅ Implies success (not "trying to get" but "already have")
- ✅ Repetition (until it feels natural)

## Resources

- [Neville Goddard Archive](https://nevillegoddardarchive.com/)
- [r/NevilleGoddard](https://reddit.com/r/NevilleGoddard)
- [Feeling Is The Secret (book)](https://www.feelingisthesecret.org/)

## License

TBD

## Contact

Built by Austen Allred  
Questions? Open an issue or reach out.

---

**Stop prompting. Start compounding.** 🚀
