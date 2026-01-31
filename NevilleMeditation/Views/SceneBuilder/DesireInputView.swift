import SwiftUI

struct DesireInputView: View {
    @Binding var desire: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("What do you want?")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Be specific. This is your desire, your wish, your goal.")
                .font(.body)
                .foregroundColor(.secondary)
            
            TextField("I want to...", text: $desire, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .lineLimit(3...6)
            
            Spacer()
            
            VStack(alignment: .leading, spacing: 10) {
                Text("Examples:")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)
                
                Text("• Move to Austin")
                Text("• Get my dream job")
                Text("• Marry my partner")
                Text("• Buy a house")
            }
            .font(.caption)
            .foregroundColor(.secondary)
        }
        .padding()
    }
}
