import SwiftUI

struct VisualizationRow: View {
    let visualization: Visualization
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(visualization.summary)
                    .font(.headline)
                
                Spacer()
                
                if visualization.isActive {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 8, height: 8)
                }
            }
            
            Text(visualization.desire)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(2)
            
            HStack {
                Label("\(visualization.completionCount)", systemImage: "repeat")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                if let lastPracticed = visualization.lastPracticedAt {
                    Text("• \(lastPracticed, style: .relative) ago")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                if visualization.isManifested {
                    Text("• ✓ Manifested")
                        .font(.caption)
                        .foregroundColor(.green)
                }
            }
        }
        .padding(.vertical, 4)
    }
}
