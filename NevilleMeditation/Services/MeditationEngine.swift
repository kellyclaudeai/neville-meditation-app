import Foundation
import Combine

@MainActor
class MeditationEngine: ObservableObject {
    @Published var phase: MeditationPhase = .notStarted
    @Published var currentText: String = ""
    @Published var progress: Double = 0.0
    @Published var isRunning = false
    
    private let tts: TextToSpeechService
    private let audio: AudioPlayerService
    private let script: ScriptGenerator
    
    private var isCancelled = false
    private var isPaused = false
    private var currentVisualization: Visualization?
    private var currentSettings: AudioSettings?
    private var currentLoop = 0
    
    enum MeditationPhase: Equatable {
        case notStarted
        case relaxation
        case transition
        case visualization(loop: Int)
        case fadeOut
        case complete
        
        var displayName: String {
            switch self {
            case .notStarted: return "Ready to begin"
            case .relaxation: return "Relaxation"
            case .transition: return "Entering your scene"
            case .visualization(let loop): return "Visualization (Loop \(loop))"
            case .fadeOut: return "Returning"
            case .complete: return "Complete"
            }
        }
    }
    
    init(tts: TextToSpeechService = TextToSpeechService(),
         audio: AudioPlayerService = AudioPlayerService(),
         script: ScriptGenerator = ScriptGenerator()) {
        self.tts = tts
        self.audio = audio
        self.script = script
    }
    
    func start(visualization: Visualization, settings: AudioSettings) async {
        isCancelled = false
        isPaused = false
        isRunning = true
        progress = 0.0
        currentVisualization = visualization
        currentSettings = settings
        currentLoop = 0
        
        // 1. Generate full script
        let fullScript = script.generate(from: visualization)
        
        // 2. Start binaural beats + ambient
        audio.playBackground(settings: settings)
        
        // 3. Relaxation phase (2 min)
        if !isCancelled {
            phase = .relaxation
            currentText = "Relaxation phase - entering a drowsy state..."
            progress = 0.1
            await tts.speak(fullScript.relaxation, rate: settings.ttsRate * 0.9)
        }
        
        // 4. Transition
        if !isCancelled {
            phase = .transition
            currentText = "Now, imagine as vividly as possible..."
            progress = 0.2
            await tts.speak(fullScript.transition, rate: settings.ttsRate)
        }
        
        // 5. Visualization loops (3-5x)
        let totalLoops = settings.loopCount
        for i in 1...totalLoops {
            if isCancelled { break }
            
            phase = .visualization(loop: i)
            currentText = fullScript.visualization
            progress = 0.2 + (Double(i) / Double(totalLoops) * 0.6)
            
            let volume = calculateVolume(loop: i, total: totalLoops)
            await tts.speak(fullScript.visualization, rate: settings.ttsRate, volume: volume)
        }
        
        // 6. Fade out
        if !isCancelled {
            phase = .fadeOut
            currentText = "It is done... gently returning..."
            progress = 0.9
            await tts.speak(fullScript.closing, rate: settings.ttsRate * 0.9)
            audio.fadeOutBackground(duration: 10)
        }
        
        // 7. Complete
        if !isCancelled {
            phase = .complete
            currentText = "Meditation complete"
            progress = 1.0
            audio.playChime()
        }
        
        isRunning = false
    }
    
    func stop() {
        isCancelled = true
        tts.stop()
        audio.stopAll()
        isRunning = false
        phase = .notStarted
        progress = 0.0
        currentText = ""
    }
    
    func pause() {
        isPaused = true
        tts.stop()
        audio.pause()
    }
    
    func resume() {
        guard isPaused, let viz = currentVisualization, let settings = currentSettings else {
            return
        }
        
        isPaused = false
        audio.resume()
        
        // Resume from current phase
        Task {
            await resumeFromCurrentPhase(visualization: viz, settings: settings)
        }
    }
    
    private func resumeFromCurrentPhase(visualization: Visualization, settings: AudioSettings) async {
        let fullScript = script.generate(from: visualization)
        
        // Resume based on current phase
        switch phase {
        case .relaxation:
            await tts.speak(fullScript.relaxation, rate: settings.ttsRate * 0.9)
        case .transition:
            await tts.speak(fullScript.transition, rate: settings.ttsRate)
        case .visualization(let loop):
            currentLoop = loop
            let volume = calculateVolume(loop: loop, total: settings.loopCount)
            await tts.speak(fullScript.visualization, rate: settings.ttsRate, volume: volume)
        case .fadeOut:
            await tts.speak(fullScript.closing, rate: settings.ttsRate * 0.9)
        default:
            break
        }
    }
    
    private func calculateVolume(loop: Int, total: Int) -> Float {
        // Fade voice on later loops so user takes over
        let fade = Float(loop - 1) / Float(total - 1)
        return 1.0 - (fade * 0.6) // Voice goes from 100% to 40%
    }
}
