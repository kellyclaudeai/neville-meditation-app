import AVFoundation
import Combine

@MainActor
class TextToSpeechService: NSObject, ObservableObject, AVSpeechSynthesizerDelegate {
    private let synthesizer = AVSpeechSynthesizer()
    private var continuation: CheckedContinuation<Void, Never>?
    
    @Published var isSpeaking = false
    @Published var currentText = ""
    
    override init() {
        super.init()
        synthesizer.delegate = self
    }
    
    func speak(_ text: String, rate: Float = 0.45, volume: Float = 1.0) async {
        // Cancel any existing speech
        if isSpeaking {
            stop()
            try? await Task.sleep(for: .milliseconds(100))
        }
        
        currentText = text
        
        await withCheckedContinuation { continuation in
            self.continuation = continuation
            
            let utterance = AVSpeechUtterance(string: text)
            utterance.rate = rate
            utterance.volume = volume
            utterance.pitchMultiplier = 0.9 // Slightly lower pitch (more calming)
            
            // Use a soothing voice
            if let voice = AVSpeechSynthesisVoice(language: "en-US") {
                utterance.voice = voice
            }
            
            isSpeaking = true
            synthesizer.speak(utterance)
        }
    }
    
    func stop() {
        synthesizer.stopSpeaking(at: .immediate)
        isSpeaking = false
        continuation?.resume()
        continuation = nil
    }
    
    // MARK: - AVSpeechSynthesizerDelegate
    
    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        Task { @MainActor in
            self.isSpeaking = false
            self.continuation?.resume()
            self.continuation = nil
        }
    }
    
    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        Task { @MainActor in
            self.isSpeaking = false
            self.continuation?.resume()
            self.continuation = nil
        }
    }
}
