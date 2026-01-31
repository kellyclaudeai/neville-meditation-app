import SwiftUI

struct SensoryDetailsView: View {
    @Binding var touchDetails: [String]
    @Binding var sightDetails: [String]
    @Binding var soundDetails: [String]
    @Binding var smellDetails: [String]
    @Binding var tasteDetails: [String]
    
    @State private var newTouch = ""
    @State private var newSight = ""
    @State private var newSound = ""
    @State private var newSmell = ""
    @State private var newTaste = ""
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {
                Text("Sensory Details")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Engage all 5 senses. The more real it feels, the better.")
                    .font(.body)
                    .foregroundColor(.secondary)
                
                // Touch
                SenseSection(
                    title: "👋 Touch",
                    details: $touchDetails,
                    newInput: $newTouch,
                    placeholder: "heavy keys in my hand",
                    examples: ["cool doorknob", "soft fabric", "warm breeze"]
                )
                
                // Sight
                SenseSection(
                    title: "👁️ Sight",
                    details: $sightDetails,
                    newInput: $newSight,
                    placeholder: "my furniture through the doorway",
                    examples: ["sunlight streaming in", "blue ocean", "smiling faces"]
                )
                
                // Sound
                SenseSection(
                    title: "👂 Sound",
                    details: $soundDetails,
                    newInput: $newSound,
                    placeholder: "keys jingling",
                    examples: ["door creaking open", "waves crashing", "laughter"]
                )
                
                // Smell
                SenseSection(
                    title: "👃 Smell",
                    details: $smellDetails,
                    newInput: $newSmell,
                    placeholder: "fresh paint",
                    examples: ["salt air", "coffee brewing", "flowers"]
                )
                
                // Taste (optional)
                SenseSection(
                    title: "👅 Taste (optional)",
                    details: $tasteDetails,
                    newInput: $newTaste,
                    placeholder: "champagne",
                    examples: ["sweet", "salty air", "mint"]
                )
            }
            .padding()
        }
    }
}

struct SenseSection: View {
    let title: String
    @Binding var details: [String]
    @Binding var newInput: String
    let placeholder: String
    let examples: [String]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)
            
            // List existing details
            ForEach(details, id: \.self) { detail in
                HStack {
                    Text("• \(detail)")
                        .font(.body)
                    Spacer()
                    Button(action: {
                        details.removeAll { $0 == detail }
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.red.opacity(0.6))
                    }
                }
            }
            
            // Add new detail
            HStack {
                TextField(placeholder, text: $newInput)
                    .textFieldStyle(.roundedBorder)
                
                Button(action: {
                    if !newInput.isEmpty {
                        details.append(newInput)
                        newInput = ""
                    }
                }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title3)
                        .foregroundColor(.blue)
                }
            }
            
            // Examples
            if details.isEmpty {
                Text("Examples: \(examples.joined(separator: ", "))")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .italic()
            }
        }
        .padding(.vertical, 5)
    }
}
