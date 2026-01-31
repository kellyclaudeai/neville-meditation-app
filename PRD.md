# Neville Goddard Visualization Meditation App - PRD

## Product Vision
An iOS app that guides users through personalized visualization meditations based on Neville Goddard's "wish fulfilled" technique, helping them create detailed first-person scenes of their desires already manifested.

## Core Philosophy (Neville Goddard's Method)

### Key Principles
1. **Living in the End** - Experience your desire as already fulfilled, not as something you're trying to get
2. **First-Person POV** - See through your own eyes, not watching yourself
3. **Sensory Rich** - Engage all 5 senses (touch, sight, sound, smell, taste)
4. **Feeling is the Secret** - The emotional state of already having it
5. **SATS (State Akin To Sleep)** - Drowsy, relaxed state before sleep
6. **Short Scene Loop** - 10-30 second scene repeated until natural
7. **Implies Success** - Scene that IMPLIES the wish is already fulfilled

### Example: The Transatlantic Cruise
Neville's famous example:
- **Desire**: Take a cruise to Barbados
- **Scene**: Feeling the railing of the ship, seeing the ocean, smelling salt air
- **Loop**: "I remember when I wanted to take this cruise... and here I am!"
- **Result**: Opportunity appeared within weeks

## App Features

### 1. Guided Scene Builder
**Input Flow:**
- What do you want? (free text)
- When it's fulfilled, where are you? (location)
- Who's with you? (people present)
- What specific action implies it's done? (key moment)

**Sensory Details Builder:**
- **Touch**: What are you touching? Texture, temperature, weight
- **Sight**: What do you see? Colors, lighting, surroundings
- **Sound**: What do you hear? Voices, ambient sounds, music
- **Smell**: What scents are present?
- **Taste**: Any tastes?

**Emotional State:**
- How do you feel? (relief, satisfaction, joy, peace, gratitude)
- What thought crosses your mind? ("I can't believe I'm finally here!")

### 2. SATS Guided Meditation
**Pre-Meditation:**
- Body scan relaxation (2-3 minutes)
- Breath work to induce drowsy state
- Countdown to theta state

**Main Meditation:**
- Voice narration of user's custom scene
- Binaural beats / ambient sound bed
- Loop the scene 3-5 times
- Gradually fade narration, let user take over
- Duration: 10-15 minutes

**Post-Meditation:**
- Gentle return to waking state
- Journal prompt (optional)
- Reminder: "It is done"

### 3. Scene Library
- Save multiple visualizations
- Edit and refine scenes
- Track which scenes feel most natural
- Archive completed manifestations

### 4. Meditation Timer
- Just play ambient sounds + binaural beats
- User does their own visualization
- Configurable duration
- Gentle end bell

### 5. Teaching Section
**Neville 101:**
- Core principles explained
- Common mistakes (3rd person view, future tense, desperation)
- Examples of effective scenes
- Ladder experiment story
- Success stories

**Scene Crafting Guide:**
- How to choose the right scene
- "Implies success" vs "trying to get"
- Using "I remember when..." technique
- Making it first-person
- Keeping it short and repeatable

### 6. Daily Practice
- Morning: Set intention, review scene
- Night: SATS meditation before sleep
- Track consistency
- Reminders (customizable)

## Technical Stack

### iOS App (SwiftUI)
```
GuidedMeditationApp/
├── Models/
│   ├── Visualization.swift (user's custom scene)
│   ├── SensoryDetail.swift
│   └── MeditationSession.swift
├── Views/
│   ├── SceneBuilderView.swift (multi-step form)
│   ├── MeditationPlayerView.swift
│   ├── LibraryView.swift
│   └── TeachingView.swift
├── Services/
│   ├── TextToSpeechService.swift (AVSpeechSynthesizer)
│   ├── AudioService.swift (binaural beats)
│   └── StorageService.swift (CoreData)
├── Assets/
│   ├── Binaural Beats (theta wave audio)
│   ├── Ambient Sounds (ocean, rain, silence)
│   └── Teaching Content (markdown)
└── App.swift
```

### Key iOS Frameworks
- **SwiftUI** - UI
- **AVFoundation** - Audio playback, TTS
- **CoreData** - Scene persistence
- **Combine** - Reactive updates
- **HealthKit** (optional) - Sleep tracking integration

### Audio Design
**Binaural Beats:**
- Theta waves (4-8 Hz) for deep relaxation
- Mix with ambient sounds (ocean, rain, silence)

**TTS Voice:**
- Warm, soothing, slow pace
- Natural inflection
- Configurable voice (iOS system voices)

## User Flow

### First Time User
1. Welcome screen → Teaching intro
2. "Let's create your first visualization"
3. Guided scene builder (step-by-step)
4. Preview meditation
5. Set daily reminder (bedtime)

### Returning User
1. Home screen shows:
   - Active visualization
   - Days practiced
   - Quick start meditation button
2. Tap → Meditation begins
3. Post-meditation → Journal or close

### Scene Creation Flow
```
1. What's your desire? (text input)
   Example: "I want to move to Austin"

2. Where are you when it's fulfilled? (location)
   Example: "My new home in Austin"

3. What are you doing? (action that implies success)
   Example: "Unlocking my front door for the first time"

4. Sensory Details:
   → Touch: "Heavy keys in my hand, smooth doorknob"
   → Sight: "Seeing my furniture through the doorway"
   → Sound: "Keys jingling, door creaking open"
   → Smell: "Fresh paint, new carpet"
   → Taste: (optional)

5. Emotion:
   → "Relief, excitement, gratitude"
   → Thought: "I'm finally home"

6. Review & Refine
   → Preview narration script
   → Adjust timing, add details
   → Save

7. Ready to meditate?
   → Start now
   → Schedule for tonight
```

## Meditation Script Template

```
[Relaxation Phase - 2 minutes]
"Get comfortable... close your eyes... take a deep breath in...
and slowly release... Feel your body sinking into the bed...
Each breath, you become more relaxed... more drowsy...
Let your thoughts drift... You're entering a peaceful state...
between waking and sleeping..."

[Transition]
"Now... imagine... as vividly as possible..."

[Scene Narration - Loop 3-5 times]
"You're standing in front of your new home in Austin...
Feel the weight of your keys in your hand...
The metal is cool... solid...
You reach for the doorknob...
It's smooth under your palm...
The door creaks open...
You see your furniture... your things... arranged inside...
The smell of fresh paint and new carpet fills your nose...
A wave of relief washes over you...
You think to yourself: 'I'm finally home...'
Feel that satisfaction... that peace... that knowing...
This is real... This is yours... It is done...

[Repeat scene, voice fades slightly]

[Final Loop - whisper]
"It is done... It is already yours..."

[Fade to silence with gentle background sounds]
```

## Design Aesthetic

### Visual Style
- **Minimal, calm, spacious**
- Deep blues, purples (nighttime vibe)
- Soft gradients
- Large, readable type
- No harsh whites (easy on eyes at night)

### Iconography
- Meditation pose
- Waves (consciousness)
- Moon/stars (SATS = night practice)
- Simple, line-based

### UX Principles
- **Frictionless** - Fewest taps to start meditation
- **Flexible** - Allow text editing at any time
- **Non-judgmental** - No "streak shame" if user misses days
- **Private** - All data stays local (no cloud sync required)

## Monetization (Optional)

### Free Tier
- 1 active visualization
- Basic binaural beats
- Core teaching content
- Standard TTS voice

### Pro Tier ($4.99/month or $39.99/year)
- Unlimited visualizations
- Premium ambient sounds
- Advanced binaural beat options
- Better TTS voices (if available)
- Export meditation audio
- Manifestation journal
- Community success stories (optional)

### Alternative: One-Time Purchase
- $19.99 - Unlock all features forever
- No subscriptions, no IAP

## Success Metrics

### Engagement
- Daily active users
- Meditation completion rate
- Average session duration
- Scene refinement frequency

### Outcomes
- User-reported manifestations
- Days until first success
- Retention (30, 60, 90 days)

### Qualitative
- App Store reviews mentioning "it worked"
- User testimonials
- Reddit/social media shares

## Development Phases

### MVP (Phase 1) - 4 weeks
- Scene builder (text-based)
- Basic TTS meditation
- One binaural beat track
- Simple storage (CoreData)
- Teaching content (static markdown)

**Deliverables:**
- Working iOS app (TestFlight)
- 1-2 example scenes pre-loaded
- Basic UI (functional, not polished)

### Phase 2 - Enhancement - 4 weeks
- UI polish (animations, gradients, theming)
- Multiple ambient sounds
- Scene library with filtering
- Daily reminders
- Journal feature
- Onboarding flow

### Phase 3 - Advanced - 4 weeks
- Apple Watch companion (meditation timer)
- Siri Shortcuts ("Start my meditation")
- HealthKit sleep integration
- Meditation history & stats
- Export audio files
- Advanced audio (layered tracks, voice EQ)

### Phase 4 - Community - Ongoing
- User-submitted success stories
- Template library (pre-made scenes)
- Social sharing (optional)
- Pro tier features

## Tech Considerations

### Text-to-Speech Quality
- iOS AVSpeechSynthesizer is decent but robotic
- Consider pre-recording voice (better quality)
- Alternative: ElevenLabs API for premium voices

### Audio Mixing
- Layer binaural beats + ambient + voice
- Adjustable volumes for each track
- Fade-in/fade-out smoothing

### Offline-First
- All data stored locally
- No account required
- Optional iCloud sync for backups

### Accessibility
- VoiceOver support
- Adjustable text size
- High contrast mode
- Haptic feedback options

## Competitive Landscape

### Existing Apps
1. **Insight Timer** - General meditation, not Neville-specific
2. **ThinkUp** - Affirmations, but not SATS-style
3. **Manifestation Magic** - Law of Attraction, lacks structure
4. **Headspace/Calm** - Mainstream, not manifestation-focused

### Differentiation
- **Neville-specific** - First app built around his exact method
- **Custom scene builder** - Not generic guided meditations
- **First-person focus** - Enforces proper technique
- **Education built-in** - Teaches the method, not just a timer

## Risk Mitigation

### Potential Issues
1. **TTS sounds robotic** → Offer pre-recorded option or premium voices
2. **Users don't understand Neville** → Robust teaching section
3. **Scenes too complex** → Simplify builder, offer templates
4. **Low retention** → Daily reminders, progress tracking

### Ethical Considerations
- Avoid medical/health claims
- Frame as "mindfulness tool" not "magic"
- Disclaimer about personal responsibility
- No guarantees (manifestation is subjective)

## Launch Strategy

### Pre-Launch
1. Build in public (Twitter, Reddit r/NevilleGoddard)
2. Beta testers from Neville community
3. Iterate based on feedback

### Launch
1. Product Hunt
2. Reddit (r/NevilleGoddard, r/lawofattraction)
3. App Store optimization (keywords: Neville, SATS, manifestation)

### Post-Launch
1. Collect success stories
2. Regular updates based on feedback
3. Build YouTube channel (app tutorials + Neville teachings)

## Next Steps

1. **Design mockups** (Figma)
2. **Build core scene builder** (SwiftUI)
3. **Implement TTS meditation engine**
4. **Test with 5-10 users**
5. **Iterate and polish**
6. **Submit to App Store**

---

## Questions for Austen

1. Do you want to build this yourself or hire a developer?
2. Monetization preference: Free, one-time, or subscription?
3. MVP only or full-featured from start?
4. Launch timeline?
5. Any specific Neville teachings to emphasize?

Ready to start building when you are. 🚀
