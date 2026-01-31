import SwiftUI
import SwiftData

struct SceneBuilderView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel: SceneBuilderViewModel
    @State private var currentStep = 0
    @State private var showingError = false
    @State private var errorMessage = ""
    
    init(modelContext: ModelContext, editingVisualization: Visualization? = nil) {
        _viewModel = StateObject(wrappedValue: SceneBuilderViewModel(modelContext: modelContext))
        if let viz = editingVisualization {
            _viewModel.wrappedValue.loadForEditing(viz)
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Progress indicator
                ProgressView(value: Double(currentStep), total: 5)
                    .padding(.horizontal)
                    .padding(.top)
                
                // Steps
                TabView(selection: $currentStep) {
                    DesireInputView(desire: $viewModel.desire)
                        .tag(0)
                    
                    LocationInputView(location: $viewModel.location)
                        .tag(1)
                    
                    ActionInputView(action: $viewModel.action)
                        .tag(2)
                    
                    SensoryDetailsView(
                        touchDetails: $viewModel.touchDetails,
                        sightDetails: $viewModel.sightDetails,
                        soundDetails: $viewModel.soundDetails,
                        smellDetails: $viewModel.smellDetails,
                        tasteDetails: $viewModel.tasteDetails
                    )
                    .tag(3)
                    
                    EmotionInputView(
                        emotionWords: $viewModel.emotionWords,
                        thoughtText: $viewModel.thoughtText
                    )
                    .tag(4)
                    
                    ReviewView(visualization: viewModel.preview())
                        .tag(5)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                
                // Navigation buttons
                HStack(spacing: 16) {
                    if currentStep > 0 {
                        Button(action: {
                            withAnimation {
                                currentStep -= 1
                            }
                        }) {
                            HStack {
                                Image(systemName: "chevron.left")
                                Text("Back")
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.gray.opacity(0.2))
                            .foregroundColor(.primary)
                            .cornerRadius(10)
                        }
                    }
                    
                    Button(action: handleNext) {
                        HStack {
                            Text(currentStep < 5 ? "Next" : "Save")
                            if currentStep < 5 {
                                Image(systemName: "chevron.right")
                            } else {
                                Image(systemName: "checkmark")
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(canProceed ? Color.blue : Color.gray.opacity(0.3))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(!canProceed)
                }
                .padding()
            }
            .navigationTitle(viewModel.isEditing ? "Edit Scene" : "Create Scene")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .alert("Error", isPresented: $showingError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(errorMessage)
            }
        }
    }
    
    private var canProceed: Bool {
        switch currentStep {
        case 0: return !viewModel.desire.isEmpty
        case 1: return !viewModel.location.isEmpty
        case 2: return !viewModel.action.isEmpty
        case 3: return true // Sensory details are optional
        case 4: return !viewModel.emotionWords.isEmpty && !viewModel.thoughtText.isEmpty
        case 5: return viewModel.isValid
        default: return false
        }
    }
    
    private func handleNext() {
        if currentStep < 5 {
            withAnimation {
                currentStep += 1
            }
        } else {
            // Save
            do {
                try viewModel.save()
                dismiss()
            } catch {
                errorMessage = "Could not save visualization: \(error.localizedDescription)"
                showingError = true
            }
        }
    }
}
