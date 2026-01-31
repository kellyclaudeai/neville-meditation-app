import SwiftUI

struct SettingsView: View {
    @State private var settings = AudioSettings.load()
    
    let ambientSoundOptions = ["ocean", "rain", "silence"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Audio Levels") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Binaural Beats Volume")
                            .font(.subheadline)
                        Slider(value: $settings.binauralVolume, in: 0...1)
                        Text("\(Int(settings.binauralVolume * 100))%")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Ambient Sound Volume")
                            .font(.subheadline)
                        Slider(value: $settings.ambientVolume, in: 0...1)
                        Text("\(Int(settings.ambientVolume * 100))%")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Section("Ambient Sound") {
                    Picker("Sound", selection: $settings.ambientSound) {
                        ForEach(ambientSoundOptions, id: \.self) { sound in
                            Text(sound.capitalized).tag(sound)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Meditation") {
                    Stepper("Visualization Loops: \(settings.loopCount)", value: $settings.loopCount, in: 3...7)
                    
                    Text("The visualization scene will repeat \(settings.loopCount) times during meditation.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Voice Speed")
                            .font(.subheadline)
                        Slider(value: $settings.ttsRate, in: 0.35...0.55)
                        Text(speedLabel)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    Link("Learn About Neville Goddard", destination: URL(string: "https://nevillegoddardarchive.com")!)
                }
            }
            .navigationTitle("Settings")
            .onChange(of: settings) { oldValue, newValue in
                newValue.save()
            }
        }
    }
    
    private var speedLabel: String {
        if settings.ttsRate < 0.4 {
            return "Very Slow"
        } else if settings.ttsRate < 0.45 {
            return "Slow"
        } else if settings.ttsRate < 0.5 {
            return "Normal"
        } else {
            return "Fast"
        }
    }
}
