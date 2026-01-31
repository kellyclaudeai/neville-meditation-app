import AVFoundation
import Combine

@MainActor
class AudioPlayerService: ObservableObject {
    private var binauralPlayer: AVAudioPlayer?
    private var ambientPlayer: AVAudioPlayer?
    
    @Published var isPlaying = false
    
    init() {
        configureAudioSession()
    }
    
    private func configureAudioSession() {
        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try audioSession.setActive(true)
        } catch {
            print("Failed to configure audio session: \(error)")
        }
    }
    
    func playBackground(settings: AudioSettings) {
        // Try to play binaural beats (if file exists)
        if let binauralURL = Bundle.main.url(forResource: "binaural_theta", withExtension: "mp3") {
            do {
                binauralPlayer = try AVAudioPlayer(contentsOf: binauralURL)
                binauralPlayer?.numberOfLoops = -1 // Infinite loop
                binauralPlayer?.volume = settings.binauralVolume
                binauralPlayer?.prepareToPlay()
                binauralPlayer?.play()
            } catch {
                print("Could not load binaural audio: \(error)")
            }
        }
        
        // Try to play ambient sound (if file exists)
        let ambientFile = "ambient_\(settings.ambientSound)"
        if let ambientURL = Bundle.main.url(forResource: ambientFile, withExtension: "mp3") {
            do {
                ambientPlayer = try AVAudioPlayer(contentsOf: ambientURL)
                ambientPlayer?.numberOfLoops = -1 // Infinite loop
                ambientPlayer?.volume = settings.ambientVolume
                ambientPlayer?.prepareToPlay()
                ambientPlayer?.play()
            } catch {
                print("Could not load ambient audio: \(error)")
            }
        }
        
        isPlaying = true
    }
    
    func fadeOutBackground(duration: TimeInterval) {
        binauralPlayer?.setVolume(0, fadeDuration: duration)
        ambientPlayer?.setVolume(0, fadeDuration: duration)
        
        Task {
            try? await Task.sleep(for: .seconds(duration))
            await MainActor.run {
                self.stopAll()
            }
        }
    }
    
    func playChime() {
        if let chimeURL = Bundle.main.url(forResource: "chime_end", withExtension: "mp3") {
            do {
                let chimePlayer = try AVAudioPlayer(contentsOf: chimeURL)
                chimePlayer.play()
            } catch {
                print("Could not load chime audio: \(error)")
            }
        }
    }
    
    func stopAll() {
        binauralPlayer?.stop()
        ambientPlayer?.stop()
        binauralPlayer = nil
        ambientPlayer = nil
        isPlaying = false
    }
    
    func pause() {
        binauralPlayer?.pause()
        ambientPlayer?.pause()
        isPlaying = false
    }
    
    func resume() {
        binauralPlayer?.play()
        ambientPlayer?.play()
        isPlaying = true
    }
}
