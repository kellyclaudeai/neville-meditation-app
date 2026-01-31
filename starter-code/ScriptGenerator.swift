import Foundation

/// Converts a Visualization model into spoken meditation script
class ScriptGenerator {
    
    /// Generate complete meditation script
    func generate(from visualization: Visualization) -> MeditationScript {
        MeditationScript(
            relaxation: generateRelaxation(),
            transition: generateTransition(),
            visualization: generateVisualization(visualization),
            closing: generateClosing()
        )
    }
    
    // MARK: - Script Sections
    
    /// Relaxation phase (2-3 minutes)
    /// Goal: Enter drowsy "State Akin To Sleep" (SATS)
    private func generateRelaxation() -> String {
        """
        Get comfortable... Close your eyes... Take a deep breath in...
        and slowly release...
        
        Feel your body sinking into the surface beneath you...
        Each breath, you become more relaxed... more drowsy...
        
        Let your shoulders drop... your jaw relax... your forehead smooth...
        
        Let your thoughts drift... You're entering a peaceful state...
        between waking and sleeping...
        
        Nothing to do... nowhere to go... Just peace... Just rest...
        
        With each breath, you sink deeper... deeper... deeper...
        into this calm, receptive state...
        """
    }
    
    /// Transition into visualization
    private func generateTransition() -> String {
        """
        Now... imagine... as vividly as possible...
        
        You're about to experience something wonderful...
        
        See it through your own eyes... Feel it in your body...
        
        This is happening now... not someday... now...
        
        Step into this moment...
        """
    }
    
    /// Main visualization scene (looped 3-5 times)
    /// Neville's technique: First-person, present tense, sensory rich
    private func generateVisualization(_ vis: Visualization) -> String {
        var script = ""
        
        // Set the scene (where + action)
        script += "You're \(vis.action)... "
        script += "in \(vis.location)... "
        script += "\n\n"
        
        // Touch (most grounding sense)
        if !vis.touchDetails.isEmpty {
            for detail in vis.touchDetails {
                script += "Feel \(detail)... "
            }
            script += "\n\n"
        }
        
        // Sight (create the environment)
        if !vis.sightDetails.isEmpty {
            for detail in vis.sightDetails {
                script += "You see \(detail)... "
            }
            script += "\n\n"
        }
        
        // Sound (adds realism)
        if !vis.soundDetails.isEmpty {
            for detail in vis.soundDetails {
                script += "You hear \(detail)... "
            }
            script += "\n\n"
        }
        
        // Smell (memory trigger)
        if !vis.smellDetails.isEmpty {
            for detail in vis.smellDetails {
                script += "The scent of \(detail) fills the air... "
            }
            script += "\n\n"
        }
        
        // Taste (optional, but powerful if present)
        if !vis.tasteDetails.isEmpty {
            for detail in vis.tasteDetails {
                script += "You taste \(detail)... "
            }
            script += "\n\n"
        }
        
        // Emotion (THE SECRET - feeling is what manifests)
        let emotions = vis.emotionWords.joined(separator: ", ")
        script += "A feeling of \(emotions) washes over you... "
        script += "\n\n"
        
        // Inner dialogue (thought that confirms it's done)
        script += "You think to yourself: '\(vis.thoughtText)'... "
        script += "\n\n"
        
        // Affirmation (Neville's phrase)
        script += "This is real... This is yours... It is done... "
        script += "\n\n"
        
        // The "remembering" technique (optional but powerful)
        script += "You remember when you wanted this... "
        script += "And now you're living it... "
        script += "\n\n"
        
        // Rest in the feeling
        script += "Feel the satisfaction... the relief... the knowing... "
        script += "It is done... "
        
        return script
    }
    
    /// Closing (fade out, affirm)
    private func generateClosing() -> String {
        """
        It is done... It is already yours...
        
        Rest in this knowing... Let go completely...
        
        There's nothing more to do... It is finished...
        
        When you're ready... take a deep breath...
        
        And gently... return...
        """
    }
}

// MARK: - Data Structures

struct MeditationScript {
    let relaxation: String
    let transition: String
    let visualization: String
    let closing: String
    
    /// Full script as single string (for preview)
    var fullText: String {
        [relaxation, transition, visualization, closing]
            .joined(separator: "\n\n---\n\n")
    }
    
    /// Estimated duration in seconds
    var estimatedDuration: TimeInterval {
        // Rough estimate: 150 words per minute at slow TTS pace
        let wordCount = fullText.split(separator: " ").count
        let minutes = Double(wordCount) / 150.0
        return minutes * 60.0
    }
}

// MARK: - Preview Helpers
extension ScriptGenerator {
    /// Generate script and return as string (for testing/preview)
    static func preview(for visualization: Visualization) -> String {
        let generator = ScriptGenerator()
        let script = generator.generate(from: visualization)
        return script.fullText
    }
}

// MARK: - Example Usage
/*
 let visualization = Visualization.example
 let generator = ScriptGenerator()
 let script = generator.generate(from: visualization)
 
 print("=== MEDITATION SCRIPT ===")
 print(script.fullText)
 print("\nEstimated duration: \(Int(script.estimatedDuration / 60)) minutes")
 */
