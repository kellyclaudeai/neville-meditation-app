import Foundation

struct AudioSettings: Codable {
    var binauralVolume: Float
    var ambientVolume: Float
    var ambientSound: String // "ocean", "rain", "silence"
    var loopCount: Int
    var ttsRate: Float
    
    static let `default` = AudioSettings(
        binauralVolume: 0.6,
        ambientVolume: 0.4,
        ambientSound: "ocean",
        loopCount: 4,
        ttsRate: 0.45
    )
    
    // Persist to UserDefaults
    private static let key = "audioSettings"
    
    func save() {
        if let encoded = try? JSONEncoder().encode(self) {
            UserDefaults.standard.set(encoded, forKey: AudioSettings.key)
        }
    }
    
    static func load() -> AudioSettings {
        guard let data = UserDefaults.standard.data(forKey: key),
              let settings = try? JSONDecoder().decode(AudioSettings.self, from: data) else {
            return .default
        }
        return settings
    }
}
