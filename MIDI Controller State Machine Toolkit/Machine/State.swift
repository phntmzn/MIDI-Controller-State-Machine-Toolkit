import Foundation

/// MIDI State Machine
final class MIDIState {

    enum State {
        case idle
        case noteOn
        case noteHeld
        case noteOff
    }

    private(set) var currentState: State = .idle
    var onStateChanged: ((State) -> Void)?

    /// Handle a MIDI note event (noteOn = true if note pressed)
    func handle(noteOn: Bool) {
        switch currentState {
        case .idle:
            if noteOn { currentState = .noteOn }
        case .noteOn:
            currentState = noteOn ? .noteHeld : .noteOff
        case .noteHeld:
            if !noteOn { currentState = .noteOff }
        case .noteOff:
            currentState = noteOn ? .noteOn : .idle
        }

        onStateChanged?(currentState)
    }
}

// Example usage
let midiState = MIDIState()
midiState.onStateChanged = { state in
    print("State changed to: \(state)")
}
midiState.handle(noteOn: true)   // idle -> noteOn
midiState.handle(noteOn: true)   // noteOn -> noteHeld
midiState.handle(noteOn: false)  // noteHeld -> noteOff
