import Foundation
import SwiftData

@MainActor
class SceneBuilderViewModel: ObservableObject {
    // Core fields
    @Published var desire: String = ""
    @Published var location: String = ""
    @Published var action: String = ""
    
    // Sensory details
    @Published var touchDetails: [String] = []
    @Published var sightDetails: [String] = []
    @Published var soundDetails: [String] = []
    @Published var smellDetails: [String] = []
    @Published var tasteDetails: [String] = []
    
    // Emotional
    @Published var emotionWords: [String] = []
    @Published var thoughtText: String = ""
    
    // Editing mode
    @Published var isEditing = false
    private var editingVisualization: Visualization?
    
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    // MARK: - Validation
    
    var isValid: Bool {
        !desire.isEmpty &&
        !location.isEmpty &&
        !action.isEmpty &&
        !emotionWords.isEmpty &&
        !thoughtText.isEmpty
    }
    
    // MARK: - Actions
    
    func reset() {
        desire = ""
        location = ""
        action = ""
        touchDetails = []
        sightDetails = []
        soundDetails = []
        smellDetails = []
        tasteDetails = []
        emotionWords = []
        thoughtText = ""
        isEditing = false
        editingVisualization = nil
    }
    
    func loadForEditing(_ visualization: Visualization) {
        self.editingVisualization = visualization
        self.isEditing = true
        
        self.desire = visualization.desire
        self.location = visualization.location
        self.action = visualization.action
        self.touchDetails = visualization.touchDetails
        self.sightDetails = visualization.sightDetails
        self.soundDetails = visualization.soundDetails
        self.smellDetails = visualization.smellDetails
        self.tasteDetails = visualization.tasteDetails
        self.emotionWords = visualization.emotionWords
        self.thoughtText = visualization.thoughtText
    }
    
    func save() throws {
        guard isValid else {
            throw ValidationError.incompleteFields
        }
        
        if let existing = editingVisualization {
            // Update existing
            existing.desire = desire
            existing.location = location
            existing.action = action
            existing.touchDetails = touchDetails
            existing.sightDetails = sightDetails
            existing.soundDetails = soundDetails
            existing.smellDetails = smellDetails
            existing.tasteDetails = tasteDetails
            existing.emotionWords = emotionWords
            existing.thoughtText = thoughtText
            existing.updatedAt = Date()
            existing.generatedScript = nil // Clear cache
        } else {
            // Create new
            let visualization = Visualization(
                desire: desire,
                location: location,
                action: action,
                touchDetails: touchDetails,
                sightDetails: sightDetails,
                soundDetails: soundDetails,
                smellDetails: smellDetails,
                tasteDetails: tasteDetails,
                emotionWords: emotionWords,
                thoughtText: thoughtText
            )
            modelContext.insert(visualization)
        }
        
        try modelContext.save()
        reset()
    }
    
    func preview() -> Visualization {
        Visualization(
            desire: desire,
            location: location,
            action: action,
            touchDetails: touchDetails,
            sightDetails: sightDetails,
            soundDetails: soundDetails,
            smellDetails: smellDetails,
            tasteDetails: tasteDetails,
            emotionWords: emotionWords,
            thoughtText: thoughtText
        )
    }
}

enum ValidationError: Error {
    case incompleteFields
}
