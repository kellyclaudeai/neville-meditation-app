import SwiftUI

struct LocationInputView: View {
    @Binding var location: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Where are you?")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("When your wish is fulfilled, where are you? Be specific about the place.")
                .font(.body)
                .foregroundColor(.secondary)
            
            TextField("I'm in...", text: $location, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .lineLimit(2...4)
            
            Spacer()
            
            VStack(alignment: .leading, spacing: 10) {
                Text("Examples:")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)
                
                Text("• My new home in Austin")
                Text("• My corner office")
                Text("• Our wedding venue")
                Text("• The deck of the cruise ship")
            }
            .font(.caption)
            .foregroundColor(.secondary)
        }
        .padding()
    }
}
