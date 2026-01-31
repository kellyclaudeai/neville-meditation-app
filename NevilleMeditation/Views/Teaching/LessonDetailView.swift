import SwiftUI

struct LessonDetailView: View {
    let lesson: Lesson
    @State private var content: String = ""
    
    var body: some View {
        ScrollView {
            Text(content)
                .font(.body)
                .padding()
        }
        .navigationTitle(lesson.title)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadContent()
        }
    }
    
    private func loadContent() {
        guard let url = Bundle.main.url(forResource: lesson.id, withExtension: "md", subdirectory: "Resources/Teaching"),
              let markdown = try? String(contentsOf: url) else {
            content = "Content not available."
            return
        }
        
        // Parse simple markdown to plain text
        content = parseMarkdown(markdown)
    }
    
    private func parseMarkdown(_ markdown: String) -> String {
        var result = markdown
        
        // Headers (# -> Bold larger text)
        result = result.replacingOccurrences(of: "## ", with: "\n\n")
        result = result.replacingOccurrences(of: "# ", with: "\n")
        
        // Bold (**text**)
        result = result.replacingOccurrences(of: "**", with: "")
        
        // Emoji & bullet cleanup
        result = result.trimmingCharacters(in: .whitespacesAndNewlines)
        
        return result
    }
}
