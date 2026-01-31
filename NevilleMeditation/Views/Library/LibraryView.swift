import SwiftUI
import SwiftData

struct LibraryView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Visualization.updatedAt, order: .reverse) private var visualizations: [Visualization]
    
    @State private var showingNewScene = false
    @State private var selectedVisualization: Visualization?
    @State private var showingMeditation = false
    @State private var showingEdit = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                if visualizations.isEmpty {
                    EmptyLibraryView(showingNewScene: $showingNewScene)
                } else {
                    List {
                        ForEach(visualizations) { visualization in
                            Button(action: {
                                selectedVisualization = visualization
                                showingMeditation = true
                            }) {
                                VisualizationRow(visualization: visualization)
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button(role: .destructive, action: {
                                    deleteVisualization(visualization)
                                }) {
                                    Label("Delete", systemImage: "trash")
                                }
                                
                                Button(action: {
                                    selectedVisualization = visualization
                                    showingEdit = true
                                }) {
                                    Label("Edit", systemImage: "pencil")
                                }
                                .tint(.blue)
                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("My Visualizations")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: {
                        showingNewScene = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingNewScene) {
                SceneBuilderView(modelContext: modelContext)
            }
            .sheet(isPresented: $showingEdit) {
                if let viz = selectedVisualization {
                    SceneBuilderView(modelContext: modelContext, editingVisualization: viz)
                }
            }
            .fullScreenCover(isPresented: $showingMeditation) {
                if let viz = selectedVisualization {
                    MeditationPlayerView(visualization: viz, modelContext: modelContext)
                }
            }
        }
    }
    
    private func deleteVisualization(_ visualization: Visualization) {
        modelContext.delete(visualization)
        try? modelContext.save()
    }
}

struct EmptyLibraryView: View {
    @Binding var showingNewScene: Bool
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "sparkles")
                .font(.system(size: 60))
                .foregroundColor(.purple.opacity(0.6))
            
            Text("No Visualizations Yet")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Create your first visualization to begin manifesting your desires using Neville Goddard's technique.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: {
                showingNewScene = true
            }) {
                HStack {
                    Image(systemName: "plus.circle.fill")
                    Text("Create Your First Scene")
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding(.top, 10)
        }
    }
}
