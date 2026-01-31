import SwiftUI

struct ReviewView: View {
    let visualization: Visualization
    @State private var showingScript = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Review Your Scene")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                // Summary
                VStack(alignment: .leading, spacing: 15) {
                    DetailRow(label: "Desire", value: visualization.desire)
                    DetailRow(label: "Location", value: visualization.location)
                    DetailRow(label: "Action", value: visualization.action)
                    
                    if !visualization.touchDetails.isEmpty {
                        DetailList(label: "Touch", items: visualization.touchDetails)
                    }
                    
                    if !visualization.sightDetails.isEmpty {
                        DetailList(label: "Sight", items: visualization.sightDetails)
                    }
                    
                    if !visualization.soundDetails.isEmpty {
                        DetailList(label: "Sound", items: visualization.soundDetails)
                    }
                    
                    if !visualization.smellDetails.isEmpty {
                        DetailList(label: "Smell", items: visualization.smellDetails)
                    }
                    
                    if !visualization.tasteDetails.isEmpty {
                        DetailList(label: "Taste", items: visualization.tasteDetails)
                    }
                    
                    DetailList(label: "Emotions", items: visualization.emotionWords)
                    DetailRow(label: "Thought", value: visualization.thoughtText)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                
                // Preview script button
                Button(action: {
                    showingScript = true
                }) {
                    HStack {
                        Image(systemName: "doc.text")
                        Text("Preview Meditation Script")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .foregroundColor(.blue)
                    .cornerRadius(10)
                }
                
                Text("Make sure everything feels right. You can always edit later.")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.top, 5)
            }
            .padding()
        }
        .sheet(isPresented: $showingScript) {
            ScriptPreviewView(visualization: visualization)
        }
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.secondary)
            Text(value)
                .font(.body)
        }
    }
}

struct DetailList: View {
    let label: String
    let items: [String]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.secondary)
            ForEach(items, id: \.self) { item in
                Text("• \(item)")
                    .font(.body)
            }
        }
    }
}

struct ScriptPreviewView: View {
    let visualization: Visualization
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                Text(generateScript())
                    .font(.body)
                    .padding()
            }
            .navigationTitle("Meditation Script")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func generateScript() -> String {
        let generator = ScriptGenerator()
        let script = generator.generate(from: visualization)
        return script.fullText
    }
}
