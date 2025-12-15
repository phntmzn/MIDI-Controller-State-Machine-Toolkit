# MIDI Controller State Machine Toolkit

A SwiftUI application demonstrating a MIDI note-based state machine with real-time input handling, visualization, and logging.

---

## Features

- Handles real-time MIDI input using CoreMIDI
- State machine for note events: Idle, NoteOn, NoteHeld, NoteOff
- Visualizes current state in SwiftUI
- Logging of state transitions and MIDI note events
- Modular architecture: MIDI, StateMachine, Views, Utilities

---

## Project Structure

```
MIDIStateMachine/
├── MIDI/
│   └── MIDIManager.swift          # Handles MIDI input/output
├── Machine/
│   └── State.swift                # Implements the state machine logic
├── Views/
│   └── StateView.swift            # SwiftUI interface to visualize state changes
└── Utilities/
    └── Logger.swift               # Logging helper for state transitions and MIDI events
```

---

## Usage

### Initialize MIDI Manager and State Machine
```swift
let midiManager = MIDIManager()
let stateMachine = MIDIState()
```

### Observe State Changes
```swift
stateMachine.onStateChanged = { state in
    print("State changed to: \(state)")
}
```

### Handle MIDI Notes
```swift
midiManager.onNoteReceived = { note, velocity, channel in
    print("Received note: \(note), velocity: \(velocity), channel: \(channel)")
    stateMachine.handle(noteOn: velocity > 0)
}
```

### SwiftUI View
```swift
StateView() // Displays current state and allows simulating Note On/Off
```

---

## Roadmap

- Support polyphonic state tracking
- Enhanced UI with indicators for held notes
- Integration with other MIDI processing tools
- Export state logs for analysis

---

## License

MIT License

Interactive MIDI state machine with logging and visualization in SwiftUI.
