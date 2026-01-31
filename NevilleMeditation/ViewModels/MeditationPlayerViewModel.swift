import Foundation
import SwiftData

@MainActor
class MeditationPlayerViewModel: ObservableObject {
    @Published var isPlaying = false
    @Published var phase: MeditationEngine.MeditationPhase = .notStarted
    @Published var progress: Double = 0.0
    @Published var currentText: String = ""
    
    private let engine: MeditationEngine
    private let modelContext: ModelContext
    private var currentSession: MeditationSession?
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        self.engine = MeditationEngine()
    }
    
    func startMeditation(visualization: Visualization) {
        guard !isPlaying else { return }
        
        // Create session
        currentSession = MeditationSession(visualizationId: visualization.id)
        
        isPlaying = true
        
        Task {
            // Load settings
            let settings = AudioSettings.load()
            
            // Start observing engine updates BEFORE starting
            observeEngine()
            
            // Start engine
            await engine.start(visualization: visualization, settings: settings)
            
            // When complete, update session and visualization
            if engine.phase == .complete {
                completeSession(visualization: visualization)
            }
        }
    }
    
    func stopMeditation() {
        engine.stop()
        isPlaying = false
        phase = .notStarted
        progress = 0.0
        currentText = ""
        currentSession = nil
    }
    
    func pauseMeditation() {
        engine.pause()
        isPlaying = false
    }
    
    func resumeMeditation() {
        engine.resume()
        isPlaying = true
    }
    
    private func observeEngine() {
        // Subscribe to engine updates
        Task {
            while isPlaying {
                phase = engine.phase
                progress = engine.progress
                currentText = engine.currentText
                
                try? await Task.sleep(for: .milliseconds(100))
            }
        }
    }
    
    private func completeSession(visualization: Visualization) {
        // Mark session complete
        currentSession?.complete()
        
        // Save session
        if let session = currentSession {
            modelContext.insert(session)
        }
        
        // Update visualization
        visualization.recordPractice()
        
        // Save
        try? modelContext.save()
        
        isPlaying = false
    }
}
