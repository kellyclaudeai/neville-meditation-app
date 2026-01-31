import SwiftUI

struct EmotionInputView: View {
    @Binding var emotionWords: [String]
    @Binding var thoughtText: String
    
    @State private var newEmotion = ""
    
    let suggestedEmotions = [
        "relief", "gratitude", "joy", "peace", "satisfaction",
        "excitement", "freedom", "love", "confidence", "calm"
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {
                Text("Emotion & Thought")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Feeling is the secret. How do you feel when your wish is fulfilled?")
                    .font(.body)
                    .foregroundColor(.secondary)
                
                // Emotion words
                VStack(alignment: .leading, spacing: 10) {
                    Text("Emotions")
                        .font(.headline)
                    
                    // Selected emotions
                    FlowLayout(spacing: 8) {
                        ForEach(emotionWords, id: \.self) { emotion in
                            EmotionChip(text: emotion, selected: true) {
                                emotionWords.removeAll { $0 == emotion }
                            }
                        }
                    }
                    
                    // Suggested emotions
                    Text("Tap to add:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.top, 5)
                    
                    FlowLayout(spacing: 8) {
                        ForEach(suggestedEmotions.filter { !emotionWords.contains($0) }, id: \.self) { emotion in
                            EmotionChip(text: emotion, selected: false) {
                                if !emotionWords.contains(emotion) {
                                    emotionWords.append(emotion)
                                }
                            }
                        }
                    }
                    
                    // Custom emotion
                    HStack {
                        TextField("Add custom emotion...", text: $newEmotion)
                            .textFieldStyle(.roundedBorder)
                        
                        Button(action: {
                            if !newEmotion.isEmpty && !emotionWords.contains(newEmotion) {
                                emotionWords.append(newEmotion)
                                newEmotion = ""
                            }
                        }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title3)
                                .foregroundColor(.blue)
                        }
                    }
                }
                
                Divider()
                    .padding(.vertical, 10)
                
                // Inner thought
                VStack(alignment: .leading, spacing: 10) {
                    Text("Inner Thought")
                        .font(.headline)
                    
                    Text("What thought crosses your mind in this moment?")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    TextField("I'm finally home", text: $thoughtText, axis: .vertical)
                        .textFieldStyle(.roundedBorder)
                        .lineLimit(2...4)
                    
                    Text("Examples: \"I can't believe I'm here\", \"It is done\", \"I'm so grateful\"")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .italic()
                }
            }
            .padding()
        }
    }
}

struct EmotionChip: View {
    let text: String
    let selected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(text)
                .font(.subheadline)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(selected ? Color.blue : Color.gray.opacity(0.2))
                .foregroundColor(selected ? .white : .primary)
                .cornerRadius(16)
        }
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = FlowResult(in: proposal.replacingUnspecifiedDimensions().width, subviews: subviews, spacing: spacing)
        return result.size
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = FlowResult(in: bounds.width, subviews: subviews, spacing: spacing)
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + result.positions[index].x, y: bounds.minY + result.positions[index].y), proposal: .unspecified)
        }
    }
    
    struct FlowResult {
        var size: CGSize
        var positions: [CGPoint]
        
        init(in maxWidth: CGFloat, subviews: Subviews, spacing: CGFloat) {
            var positions: [CGPoint] = []
            var size: CGSize = .zero
            var currentX: CGFloat = 0
            var currentY: CGFloat = 0
            var lineHeight: CGFloat = 0
            
            for subview in subviews {
                let subviewSize = subview.sizeThatFits(.unspecified)
                
                if currentX + subviewSize.width > maxWidth && currentX > 0 {
                    currentX = 0
                    currentY += lineHeight + spacing
                    lineHeight = 0
                }
                
                positions.append(CGPoint(x: currentX, y: currentY))
                currentX += subviewSize.width + spacing
                lineHeight = max(lineHeight, subviewSize.height)
                size.width = max(size.width, currentX)
                size.height = currentY + lineHeight
            }
            
            self.size = size
            self.positions = positions
        }
    }
}
