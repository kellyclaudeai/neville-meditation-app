import SwiftUI
import SwiftData

@main
struct NevilleMeditationApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Visualization.self,
            MeditationSession.self
        ])
        
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            let container = try ModelContainer(for: schema, configurations: [modelConfiguration])
            
            // Add example visualizations on first launch
            let context = container.mainContext
            let descriptor = FetchDescriptor<Visualization>()
            let existingVisualizations = try? context.fetch(descriptor)
            
            if existingVisualizations?.isEmpty ?? true {
                // Add examples
                context.insert(Visualization.example)
                context.insert(Visualization.transatlanticCruise)
                try? context.save()
            }
            
            return container
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
