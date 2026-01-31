# Audio Files Needed

Place the following audio files in this directory:

## Required Files

1. **binaural_theta.mp3**
   - Theta wave binaural beats (4-8 Hz)
   - Duration: 20+ minutes (will loop)
   - Can generate at: mynoise.net or use a binaural beat generator

2. **ambient_ocean.mp3**
   - Gentle ocean waves
   - Duration: 20+ minutes (will loop)
   - Sources: freesound.org, YouTube Audio Library

3. **ambient_rain.mp3**
   - Soft rain sounds
   - Duration: 20+ minutes (will loop)
   - Sources: freesound.org, YouTube Audio Library

4. **ambient_silence.mp3**
   - Very quiet room tone (for those who prefer no ambient)
   - Duration: 20+ minutes (or just silence)

5. **chime_end.mp3**
   - Gentle bell or singing bowl (signals meditation end)
   - Duration: 3-5 seconds
   - Sources: freesound.org

## How to Add to Xcode

1. Drag audio files into this folder in Xcode
2. Check "Copy items if needed"
3. Ensure "Target Membership" includes NevilleMeditation

## Testing Without Audio

The app will run without these files - it will just play TTS narration without background audio. Audio loading failures are logged but don't crash the app.
