import SwiftUI

struct ActionInputView: View {
    @Binding var action: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("What are you doing?")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Choose an action that IMPLIES your wish is already fulfilled. Not trying to get it—you already have it.")
                .font(.body)
                .foregroundColor(.secondary)
            
            TextField("I'm...", text: $action, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .lineLimit(2...4)
            
            Spacer()
            
            VStack(alignment: .leading, spacing: 10) {
                Text("Neville's Principle:")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)
                
                Text("Pick a scene that IMPLIES success:")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text("❌ Going on a first date (implies you don't have them)")
                    .font(.caption)
                    .foregroundColor(.red.opacity(0.8))
                
                Text("✅ Waking up next to them (implies you're together)")
                    .font(.caption)
                    .foregroundColor(.green.opacity(0.8))
            }
        }
        .padding()
    }
}
