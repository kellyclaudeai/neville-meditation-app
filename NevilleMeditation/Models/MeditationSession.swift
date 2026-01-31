import Foundation
import SwiftData

@Model
class MeditationSession {
    var id: UUID
    var visualizationId: UUID
    var startedAt: Date
    var completedAt: Date?
    var durationSeconds: Int
    var completed: Bool
    var notes: String?
    
    init(visualizationId: UUID) {
        self.id = UUID()
        self.visualizationId = visualizationId
        self.startedAt = Date()
        self.durationSeconds = 0
        self.completed = false
    }
    
    func complete(notes: String? = nil) {
        self.completed = true
        self.completedAt = Date()
        self.notes = notes
        
        if let started = startedAt as Date?, let completed = completedAt as Date? {
            self.durationSeconds = Int(completed.timeIntervalSince(started))
        }
    }
}
