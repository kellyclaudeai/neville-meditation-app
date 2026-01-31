import Foundation
import SwiftData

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
    var tasteDetails: [String]
    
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
    
    // Generated content (cached)
    var generatedScript: String?
    
    init(
        desire: String,
        location: String,
        action: String,
        touchDetails: [String] = [],
        sightDetails: [String] = [],
        soundDetails: [String] = [],
        smellDetails: [String] = [],
        tasteDetails: [String] = [],
        emotionWords: [String] = [],
        thoughtText: String = "It is done"
    ) {
        self.id = UUID()
        self.createdAt = Date()
        self.updatedAt = Date()
        
        self.desire = desire
        self.location = location
        self.action = action
        
        self.touchDetails = touchDetails
        self.sightDetails = sightDetails
        self.soundDetails = soundDetails
        self.smellDetails = smellDetails
        self.tasteDetails = tasteDetails
        
        self.emotionWords = emotionWords
        self.thoughtText = thoughtText
        
        self.isActive = true
        self.completionCount = 0
        self.isManifested = false
    }
    
    /// Mark as practiced (increment count, update date)
    func recordPractice() {
        completionCount += 1
        lastPracticedAt = Date()
        updatedAt = Date()
    }
    
    /// Mark as manifested
    func markManifested(notes: String? = nil) {
        isManifested = true
        manifestedAt = Date()
        self.notes = notes
        updatedAt = Date()
    }
    
    /// Validation
    var isValid: Bool {
        !desire.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !location.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !action.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !emotionWords.isEmpty &&
        !thoughtText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        desire.count <= 500 &&
        location.count <= 200 &&
        action.count <= 500 &&
        thoughtText.count <= 200 &&
        emotionWords.count <= 20
    }
    
    /// Summary for UI
    var summary: String {
        "\(action) in \(location)"
    }
}

// MARK: - Preview Data
extension Visualization {
    static var example: Visualization {
        Visualization(
            desire: "Move to Austin",
            location: "My new home in Austin",
            action: "Unlocking my front door for the first time",
            touchDetails: [
                "heavy keys in my hand",
                "smooth doorknob turning",
                "cool metal against my palm"
            ],
            sightDetails: [
                "my furniture through the doorway",
                "sunlight streaming through the windows",
                "my artwork on the walls"
            ],
            soundDetails: [
                "keys jingling",
                "door creaking open",
                "my footsteps on the hardwood floor"
            ],
            smellDetails: [
                "fresh paint",
                "new carpet"
            ],
            emotionWords: [
                "relief",
                "excitement",
                "gratitude",
                "peace"
            ],
            thoughtText: "I'm finally home"
        )
    }
    
    static var transatlanticCruise: Visualization {
        Visualization(
            desire: "Take a cruise to Barbados",
            location: "On the deck of the cruise ship",
            action: "Holding the ship's railing and gazing at the ocean",
            touchDetails: [
                "cool steel railing under my hands",
                "warm ocean breeze on my skin",
                "gentle vibration of the ship's engine"
            ],
            sightDetails: [
                "endless blue ocean stretching to the horizon",
                "white foam trailing behind the ship",
                "seagulls circling overhead"
            ],
            soundDetails: [
                "waves splashing against the hull",
                "wind whistling past",
                "distant laughter from other passengers"
            ],
            smellDetails: [
                "salt air",
                "ocean spray"
            ],
            emotionWords: [
                "freedom",
                "joy",
                "adventure",
                "satisfaction"
            ],
            thoughtText: "I remember when I wanted to take this cruise... and here I am!"
        )
    }
}
