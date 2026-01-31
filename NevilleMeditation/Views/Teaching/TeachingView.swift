import SwiftUI

struct TeachingView: View {
    let lessons = [
        Lesson(id: "intro", title: "Who is Neville Goddard?", icon: "person.circle", summary: "Learn about the teacher behind the technique"),
        Lesson(id: "sats", title: "SATS - State Akin To Sleep", icon: "moon.zzz", summary: "The drowsy state where manifestation happens"),
        Lesson(id: "principles", title: "Core Principles", icon: "star", summary: "Living in the end, feeling is the secret, and more"),
        Lesson(id: "mistakes", title: "Common Mistakes", icon: "exclamationmark.triangle", summary: "What to avoid when visualizing"),
        Lesson(id: "examples", title: "Famous Examples", icon: "book", summary: "The ladder, the cruise, and other success stories")
    ]
    
    var body: some View {
        NavigationStack {
            List(lessons) { lesson in
                NavigationLink {
                    LessonDetailView(lesson: lesson)
                } label: {
                    HStack(spacing: 15) {
                        Image(systemName: lesson.icon)
                            .font(.title2)
                            .foregroundColor(.purple)
                            .frame(width: 40)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(lesson.title)
                                .font(.headline)
                            Text(lesson.summary)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Learn the Technique")
        }
    }
}

struct Lesson: Identifiable {
    let id: String
    let title: String
    let icon: String
    let summary: String
}
