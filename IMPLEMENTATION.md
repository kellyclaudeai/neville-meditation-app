# Implementation Plan - Neville Meditation App

## Tech Stack

### Core
- **Language**: Swift 5.9+
- **UI Framework**: SwiftUI
- **Minimum iOS**: 17.0
- **Xcode**: 15.0+

### Dependencies (Swift Package Manager)
```swift
// Package.swift dependencies
.package(url: "https://github.com/AudioKit/AudioKit", from: "5.6.0"), // Audio engine
```

### Apple Frameworks
- **AVFoundation** - Audio playback, TTS
- **CoreData** - Local persistence
- **Combine** - Reactive data flow
- **HealthKit** (optional) - Sleep tracking
- **UserNotifications** - Daily reminders

## Project Structure

```
NevilleMeditation/
├── NevilleMeditationApp.swift         # App entry point
├── Models/
│   ├── Visualization.swift            # Main data model
│   ├── SensoryDetail.swift           # Touch, sight, sound, etc.
│   ├── MeditationSession.swift       # Session history
│   └── AudioSettings.swift           # User preferences
├── Views/
│   ├── ContentView.swift             # Main navigation
│   ├── SceneBuilder/
│   │   ├── SceneBuilderView.swift    # Multi-step form
│   │   ├── DesireInputView.swift
│   │   ├── LocationInputView.swift
│   │   ├── ActionInputView.swift
│   │   ├── SensoryDetailsView.swift
│   │   └── EmotionInputView.swift
│   ├── Meditation/
│   │   ├── MeditationPlayerView.swift # Main meditation UI
│   │   ├── RelaxationPhaseView.swift
│   │   └── VisualizationPhaseView.swift
│   ├── Library/
│   │   ├── LibraryView.swift         # Scene list
│   │   └── SceneDetailView.swift     # Edit existing
│   └── Teaching/
│       ├── TeachingView.swift        # Neville 101
│       └── LessonView.swift          # Individual lessons
├── Services/
│   ├── MeditationEngine.swift        # Orchestrates meditation flow
│   ├── TextToSpeechService.swift     # TTS narration
│   ├── AudioPlayerService.swift      # Binaural beats + ambient
│   ├── StorageService.swift          # CoreData wrapper
│   └── NotificationService.swift     # Daily reminders
├── ViewModels/
│   ├── SceneBuilderViewModel.swift
│   ├── MeditationPlayerViewModel.swift
│   └── LibraryViewModel.swift
├── Utilities/
│   ├── ScriptGenerator.swift         # Generate narration from scene
│   ├── AudioMixer.swift              # Mix voice + beats + ambient
│   └── Constants.swift               # Colors, durations, etc.
├── Resources/
│   ├── Audio/
│   │   ├── binaural_theta_4hz.mp3
│   │   ├── ambient_ocean.mp3
│   │   ├── ambient_rain.mp3
│   │   └── chime_end.mp3
│   └── Teaching/
│       ├── intro.md
│       ├── sats.md
│       └── examples.md
└── Persistence/
    └── NevilleMeditation.xcdatamodeld # CoreData schema
```

## Data Models

### Visualization (CoreData)
```swift
@Model
class Visualization {
    var id: UUID
    var createdAt: Date
    var updatedAt: Date
    
    // Core content
    var desire: String
    var location: String
    var action: String
    
    // Sensory details
    var touchDetails: [String]
    var sightDetails: [String]
    var soundDetails: [String]
    var smellDetails: [String]
    var tasteDetails: [String]?
    
    // Emotional
    var emotionWords: [String]
    var thoughtText: String
    
    // Meta
    var isActive: Bool
    var completionCount: Int
    var lastPracticedAt: Date?
    var isManifested: Bool
    var manifestedAt: Date?
    var notes: String?
    
    // Generated content
    var generatedScript: String?
}
```

### MeditationSession (CoreData)
```swift
@Model
class MeditationSession {
    var id: UUID
    var visualizationId: UUID
    var startedAt: Date
    var completedAt: Date?
    var durationSeconds: Int
    var completed: Bool
    var notes: String?
}
```

## Key Services

### 1. MeditationEngine.swift
Orchestrates the entire meditation flow.

```swift
class MeditationEngine: ObservableObject {
    @Published var phase: MeditationPhase = .notStarted
    @Published var currentText: String = ""
    @Published var progress: Double = 0.0
    
    private let tts: TextToSpeechService
    private let audio: AudioPlayerService
    private let script: ScriptGenerator
    
    enum MeditationPhase {
        case notStarted
        case relaxation
        case transition
        case visualization(loop: Int)
        case fadeOut
        case complete
    }
    
    func start(visualization: Visualization, settings: AudioSettings) async {
        // 1. Generate full script
        let fullScript = script.generate(from: visualization)
        
        // 2. Start binaural beats + ambient
        audio.playBackground(settings: settings)
        
        // 3. Relaxation phase (2 min)
        phase = .relaxation
        await tts.speak(fullScript.relaxation, rate: 0.4)
        
        // 4. Transition
        phase = .transition
        await tts.speak(fullScript.transition, rate: 0.45)
        
        // 5. Visualization loops (3-5x)
        for i in 1...settings.loopCount {
            phase = .visualization(loop: i)
            let volume = calculateVolume(loop: i, total: settings.loopCount)
            await tts.speak(fullScript.visualization, rate: 0.5, volume: volume)
        }
        
        // 6. Fade out
        phase = .fadeOut
        await tts.speak(fullScript.closing, rate: 0.4)
        audio.fadeOutBackground(duration: 10)
        
        // 7. Complete
        phase = .complete
        audio.playChime()
    }
    
    private func calculateVolume(loop: Int, total: Int) -> Float {
        // Fade voice on later loops so user takes over
        let fade = Float(loop - 1) / Float(total - 1)
        return 1.0 - (fade * 0.6) // Voice goes from 100% to 40%
    }
}
```

### 2. ScriptGenerator.swift
Converts Visualization model into spoken narration.

```swift
class ScriptGenerator {
    func generate(from vis: Visualization) -> MeditationScript {
        return MeditationScript(
            relaxation: generateRelaxation(),
            transition: generateTransition(),
            visualization: generateVisualization(vis),
            closing: generateClosing()
        )
    }
    
    private func generateVisualization(_ vis: Visualization) -> String {
        var script = ""
        
        // Set the scene
        script += "You're \(vis.action)... "
        script += "in \(vis.location)... "
        
        // Touch
        if !vis.touchDetails.isEmpty {
            for detail in vis.touchDetails {
                script += "Feel \(detail)... "
            }
        }
        
        // Sight
        if !vis.sightDetails.isEmpty {
            for detail in vis.sightDetails {
                script += "You see \(detail)... "
            }
        }
        
        // Sound
        if !vis.soundDetails.isEmpty {
            for detail in vis.soundDetails {
                script += "You hear \(detail)... "
            }
        }
        
        // Smell
        if !vis.smellDetails.isEmpty {
            for detail in vis.smellDetails {
                script += "The scent of \(detail)... "
            }
        }
        
        // Emotion
        script += "A feeling of \(vis.emotionWords.joined(separator: ", ")) washes over you... "
        
        // Thought
        script += "You think to yourself: '\(vis.thoughtText)'... "
        
        // Affirmation
        script += "This is real... This is yours... It is done... "
        
        return script
    }
    
    private func generateRelaxation() -> String {
        return """
        Get comfortable... close your eyes... take a deep breath in...
        and slowly release... Feel your body sinking into the surface beneath you...
        Each breath, you become more relaxed... more drowsy...
        Let your thoughts drift... You're entering a peaceful state...
        between waking and sleeping... Nothing to do... nowhere to go...
        Just peace... Just rest... Just this moment...
        """
    }
    
    private func generateTransition() -> String {
        return """
        Now... imagine... as vividly as possible...
        You're about to experience something wonderful...
        See it through your own eyes... Feel it in your body...
        This is happening now... not someday... now...
        """
    }
    
    private func generateClosing() -> String {
        return """
        It is done... It is already yours...
        Rest in this knowing... Let go completely...
        When you're ready... gently return...
        """
    }
}

struct MeditationScript {
    let relaxation: String
    let transition: String
    let visualization: String
    let closing: String
}
```

### 3. TextToSpeechService.swift
Handles all TTS using AVSpeechSynthesizer.

```swift
import AVFoundation

class TextToSpeechService: NSObject, ObservableObject, AVSpeechSynthesizerDelegate {
    private let synthesizer = AVSpeechSynthesizer()
    private var continuation: CheckedContinuation<Void, Never>?
    
    override init() {
        super.init()
        synthesizer.delegate = self
    }
    
    func speak(_ text: String, rate: Float = 0.45, volume: Float = 1.0) async {
        await withCheckedContinuation { continuation in
            self.continuation = continuation
            
            let utterance = AVSpeechUtterance(string: text)
            utterance.rate = rate
            utterance.volume = volume
            utterance.pitchMultiplier = 0.9 // Slightly lower pitch (more calming)
            utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
            
            synthesizer.speak(utterance)
        }
    }
    
    func stop() {
        synthesizer.stopSpeaking(at: .immediate)
        continuation?.resume()
        continuation = nil
    }
    
    // Delegate
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        continuation?.resume()
        continuation = nil
    }
}
```

### 4. AudioPlayerService.swift
Manages binaural beats and ambient sounds.

```swift
import AVFoundation

class AudioPlayerService: ObservableObject {
    private var binauralPlayer: AVAudioPlayer?
    private var ambientPlayer: AVAudioPlayer?
    
    func playBackground(settings: AudioSettings) {
        // Binaural beats (looped)
        if let binauralURL = Bundle.main.url(forResource: "binaural_theta_4hz", withExtension: "mp3") {
            binauralPlayer = try? AVAudioPlayer(contentsOf: binauralURL)
            binauralPlayer?.numberOfLoops = -1 // Infinite
            binauralPlayer?.volume = settings.binauralVolume
            binauralPlayer?.play()
        }
        
        // Ambient sound (looped)
        if let ambientURL = Bundle.main.url(forResource: settings.ambientSound, withExtension: "mp3") {
            ambientPlayer = try? AVAudioPlayer(contentsOf: ambientURL)
            ambientPlayer?.numberOfLoops = -1
            ambientPlayer?.volume = settings.ambientVolume
            ambientPlayer?.play()
        }
    }
    
    func fadeOutBackground(duration: TimeInterval) {
        binauralPlayer?.setVolume(0, fadeDuration: duration)
        ambientPlayer?.setVolume(0, fadeDuration: duration)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
            self.binauralPlayer?.stop()
            self.ambientPlayer?.stop()
        }
    }
    
    func playChime() {
        if let chimeURL = Bundle.main.url(forResource: "chime_end", withExtension: "mp3") {
            let chimePlayer = try? AVAudioPlayer(contentsOf: chimeURL)
            chimePlayer?.play()
        }
    }
    
    func stopAll() {
        binauralPlayer?.stop()
        ambientPlayer?.stop()
    }
}
```

## UI Views (SwiftUI)

### SceneBuilderView.swift
Multi-step form to create visualization.

```swift
struct SceneBuilderView: View {
    @StateObject private var viewModel = SceneBuilderViewModel()
    @State private var currentStep = 0
    
    var body: some View {
        VStack {
            ProgressView(value: Double(currentStep), total: 6)
                .padding()
            
            TabView(selection: $currentStep) {
                DesireInputView(text: $viewModel.desire)
                    .tag(0)
                LocationInputView(text: $viewModel.location)
                    .tag(1)
                ActionInputView(text: $viewModel.action)
                    .tag(2)
                SensoryDetailsView(details: $viewModel.sensoryDetails)
                    .tag(3)
                EmotionInputView(
                    emotions: $viewModel.emotions,
                    thought: $viewModel.thought
                )
                    .tag(4)
                ReviewView(visualization: viewModel.preview())
                    .tag(5)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            
            HStack {
                if currentStep > 0 {
                    Button("Back") {
                        withAnimation { currentStep -= 1 }
                    }
                }
                Spacer()
                Button(currentStep < 5 ? "Next" : "Save") {
                    if currentStep < 5 {
                        withAnimation { currentStep += 1 }
                    } else {
                        viewModel.save()
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Create Visualization")
    }
}
```

### MeditationPlayerView.swift
Main meditation UI.

```swift
struct MeditationPlayerView: View {
    let visualization: Visualization
    @StateObject private var engine = MeditationEngine()
    @State private var isPlaying = false
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [.indigo.opacity(0.8), .purple.opacity(0.6), .black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                // Phase indicator
                Text(phaseText)
                    .font(.title3)
                    .foregroundColor(.white.opacity(0.8))
                
                // Current narration text
                Text(engine.currentText)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .padding()
                
                Spacer()
                
                // Play/Pause button
                Button(action: {
                    if isPlaying {
                        engine.pause()
                    } else {
                        Task {
                            await engine.start(
                                visualization: visualization,
                                settings: AudioSettings.default
                            )
                        }
                    }
                    isPlaying.toggle()
                }) {
                    Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.white)
                }
                
                // Progress bar
                ProgressView(value: engine.progress)
                    .tint(.white)
                    .padding(.horizontal, 40)
            }
            .padding()
        }
        .navigationBarHidden(true)
    }
    
    private var phaseText: String {
        switch engine.phase {
        case .notStarted: return "Ready to begin"
        case .relaxation: return "Relaxation"
        case .transition: return "Entering your scene"
        case .visualization(let loop): return "Visualization (Loop \(loop))"
        case .fadeOut: return "Returning"
        case .complete: return "Complete"
        }
    }
}
```

## Development Roadmap

### Week 1: Core Models + Storage
- [ ] Create Xcode project
- [ ] Set up CoreData schema
- [ ] Build Visualization and MeditationSession models
- [ ] Implement StorageService (CRUD operations)
- [ ] Unit tests for models

### Week 2: Scene Builder UI
- [ ] SceneBuilderView multi-step form
- [ ] All input views (desire, location, action, sensory, emotion)
- [ ] Form validation
- [ ] Review/preview screen
- [ ] Save functionality

### Week 3: Meditation Engine
- [ ] ScriptGenerator (model → narration)
- [ ] TextToSpeechService (AVSpeechSynthesizer)
- [ ] AudioPlayerService (binaural beats + ambient)
- [ ] MeditationEngine (orchestration)
- [ ] Test full flow

### Week 4: Player UI + Polish
- [ ] MeditationPlayerView
- [ ] Phase animations
- [ ] Progress tracking
- [ ] Library view (list all visualizations)
- [ ] Settings screen
- [ ] Daily notifications

### Week 5: Teaching Content
- [ ] Teaching section views
- [ ] Markdown content for lessons
- [ ] Onboarding flow
- [ ] Example visualizations (pre-loaded)

### Week 6: Testing + Launch Prep
- [ ] Beta testing with 5-10 users
- [ ] Bug fixes
- [ ] App Store assets (screenshots, description)
- [ ] Submit to TestFlight
- [ ] Soft launch

## Audio Assets Needed

### Binaural Beats
- **Theta waves (4-8 Hz)** - Deep relaxation, SATS state
- Duration: 20 minutes (looped)
- Format: 320kbps MP3

### Ambient Sounds
- Ocean waves (gentle, rhythmic)
- Light rain (soft patter)
- Silence (for purists)
- Duration: 20 minutes each

### Chime
- Tibetan singing bowl or gentle bell
- Signals end of meditation
- 3-5 seconds

### Where to Get Audio
- **AudioKit** - Generate binaural beats programmatically
- **Freesound.org** - CC0 ambient sounds
- **Epidemic Sound** - Royalty-free (paid)
- **Record custom** - Hire voice actor for premium TTS alternative

## Testing Plan

### Unit Tests
- ScriptGenerator output correctness
- Visualization model validation
- Storage CRUD operations

### Integration Tests
- TTS → Audio mixing
- Complete meditation flow
- Persistence across app restarts

### User Testing
- 5-10 beta testers from r/NevilleGoddard
- Collect feedback on:
  - Ease of scene creation
  - Voice quality (TTS)
  - Meditation effectiveness
  - UI clarity
- Iterate based on feedback

## Future Enhancements (Post-MVP)

1. **Apple Watch app** - Meditation timer, haptic feedback
2. **Siri Shortcuts** - "Hey Siri, start my meditation"
3. **HealthKit integration** - Track sleep quality correlation
4. **Voice recording** - Record your own voice instead of TTS
5. **Community templates** - Pre-made scenes by category
6. **Export audio** - Download meditation as MP3
7. **Multi-language** - Localize for Spanish, French, etc.
8. **Advanced audio** - ElevenLabs API for ultra-realistic voice

## Questions for Next Steps

1. Should we start with MVP or build more features upfront?
2. Do you want to code this yourself or need help?
3. Any specific design aesthetic in mind?
4. Monetization: free, paid, or freemium?
5. Target launch date?

Ready to start building when you are. Let me know what to tackle first. 🚀
