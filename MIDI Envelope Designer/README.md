# MIDI Envelope Designer

A Swift-based application for designing and visualizing MIDI envelopes using ADSR (Attack, Hold, Decay, Sustain, Release) shapes.

---

## Features

- Define and customize AHDSR envelopes
- Real-time visualization of envelope curves
- Integration with live MIDI input
- Modular architecture with MIDI handling, envelope generation, views, and utilities

---

## Project Structure

```
MIDIEnvelopeDesigner/
├── MIDI/
│   └── MIDIManager.swift        # Handles MIDI input/output
├── Envelopes/
│   └── AHDSR.swift              # Defines ADSR envelope generation
├── Views/
│   └── EnvelopeView.swift       # SwiftUI view to visualize and control envelopes
└── Utilities/
    └── EnvelopeUtils.swift      # Helper functions for envelope calculations
```

---

## Usage

### Create an AHDSR Envelope
```swift
let envelope = AHDSR(attack: 0.1, hold: 0.05, decay: 0.2, sustain: 0.7, release: 0.3)
let valueAtTime = envelope.value(at: 0.25, noteOn: 0.0, noteOff: 0.5)
print("Envelope value: \(valueAtTime)")
```

### Integrate with MIDI Manager
```swift
let midiManager = MIDIManager()
midiManager.onNoteReceived = { note, velocity, channel in
    // Trigger envelope for the note
}
```

### Visualize Envelope in SwiftUI
```swift
EnvelopeView() // Displays interactive envelope curve
```

---

## Roadmap

- Live MIDI input triggering envelope playback
- Adjustable ADSR sliders and real-time curve updates
- Export envelope data for use in other MIDI apps
- Advanced curve shaping options (e.g., exponential, logarithmic)

---

## License

MIT License

Design, visualize, and experiment with MIDI envelopes in real time using Swift and SwiftUI.
