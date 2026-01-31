import Foundation

struct AudioSettings: Codable {
    var binauralVolume: Float {
        didSet {
            binauralVolume = max(0, min(1.0, binauralVolume))
        }
    }
    var ambientVolume: Float {
        didSet {
            ambientVolume = max(0, min(1.0, ambientVolume))
        }
    }
    var ambientSound: String // "ocean", "rain", "silence"
    var loopCount: Int {
        didSet {
            loopCount = max(1, min(10, loopCount))
        }
    }
    var ttsRate: Float {
        didSet {
            ttsRate = max(0.1, min(1.0, ttsRate))
        }
    }
    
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
