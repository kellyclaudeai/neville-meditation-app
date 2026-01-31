import SwiftUI
import SwiftData

struct MeditationPlayerView: View {
    let visualization: Visualization
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel: MeditationPlayerViewModel
    
    init(visualization: Visualization, modelContext: ModelContext) {
        self.visualization = visualization
        _viewModel = StateObject(wrappedValue: MeditationPlayerViewModel(modelContext: modelContext))
    }
    
    var body: some View {
        ZStack {
            // Gradient background
            LinearGradient(
                colors: [
                    Color.indigo.opacity(0.8),
                    Color.purple.opacity(0.6),
                    Color.black
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                // Close button
                HStack {
                    Spacer()
                    Button(action: {
                        viewModel.stopMeditation()
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .padding()
                
                Spacer()
                
                // Phase indicator
                Text(viewModel.phase.displayName)
                    .font(.title3)
                    .foregroundColor(.white.opacity(0.8))
                
                // Current narration text
                Text(viewModel.currentText)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .padding(.horizontal, 30)
                    .frame(height: 200)
                
                Spacer()
                
                // Play/Pause/Stop buttons
                HStack(spacing: 40) {
                    if viewModel.isPlaying {
                        Button(action: {
                            viewModel.pauseMeditation()
                        }) {
                            Image(systemName: "pause.circle.fill")
                                .font(.system(size: 70))
                                .foregroundColor(.white)
                        }
                        
                        Button(action: {
                            viewModel.stopMeditation()
                        }) {
                            Image(systemName: "stop.circle.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.white.opacity(0.7))
                        }
                    } else if viewModel.phase == .complete {
                        VStack(spacing: 15) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 70))
                                .foregroundColor(.green)
                            
                            Text("Meditation Complete")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Button(action: {
                                dismiss()
                            }) {
                                Text("Close")
                                    .padding(.horizontal, 30)
                                    .padding(.vertical, 12)
                                    .background(Color.white.opacity(0.2))
                                    .foregroundColor(.white)
                                    .cornerRadius(20)
                            }
                        }
                    } else {
                        Button(action: {
                            viewModel.startMeditation(visualization: visualization)
                        }) {
                            Image(systemName: "play.circle.fill")
                                .font(.system(size: 80))
                                .foregroundColor(.white)
                        }
                    }
                }
                
                // Progress bar
                VStack(spacing: 8) {
                    ProgressView(value: viewModel.progress)
                        .tint(.white)
                        .padding(.horizontal, 40)
                    
                    Text("\(Int(viewModel.progress * 100))%")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.6))
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationBarHidden(true)
    }
}
