import Foundation
import SwiftData

enum StorageError: Error {
    case saveFailed(Error)
    case fetchFailed(Error)
    case deleteFailed(Error)
    case invalidData
}

@MainActor
class StorageService {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    // MARK: - Visualization Operations
    
    func saveVisualization(_ visualization: Visualization) throws {
        guard visualization.isValid else {
            throw StorageError.invalidData
        }
        
        do {
            modelContext.insert(visualization)
            try modelContext.save()
        } catch {
            throw StorageError.saveFailed(error)
        }
    }
    
    func updateVisualization(_ visualization: Visualization) throws {
        visualization.updatedAt = Date()
        try modelContext.save()
    }
    
    func deleteVisualization(_ visualization: Visualization) throws {
        modelContext.delete(visualization)
        try modelContext.save()
    }
    
    func fetchAllVisualizations() throws -> [Visualization] {
        let descriptor = FetchDescriptor<Visualization>(
            sortBy: [SortDescriptor(\.updatedAt, order: .reverse)]
        )
        return try modelContext.fetch(descriptor)
    }
    
    func fetchActiveVisualizations() throws -> [Visualization] {
        let descriptor = FetchDescriptor<Visualization>(
            predicate: #Predicate { $0.isActive },
            sortBy: [SortDescriptor(\.updatedAt, order: .reverse)]
        )
        return try modelContext.fetch(descriptor)
    }
    
    // MARK: - MeditationSession Operations
    
    func saveMeditationSession(_ session: MeditationSession) throws {
        modelContext.insert(session)
        try modelContext.save()
    }
    
    func fetchSessions(for visualizationId: UUID) throws -> [MeditationSession] {
        let descriptor = FetchDescriptor<MeditationSession>(
            predicate: #Predicate { $0.visualizationId == visualizationId },
            sortBy: [SortDescriptor(\.startedAt, order: .reverse)]
        )
        return try modelContext.fetch(descriptor)
    }
}
