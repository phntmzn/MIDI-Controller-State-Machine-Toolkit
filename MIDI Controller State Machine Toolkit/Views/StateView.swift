

import SwiftUI

struct StateView: View {

    @StateObject private var midiManager = MIDIManager()
    @StateObject private var stateMachine = MIDIState()

    @State private var currentState: MIDIState.State = .idle

    var body: some View {
        VStack(spacing: 20) {
            Text("MIDI State Machine")
                .font(.largeTitle)
                .bold()
                .padding()

            Text("Current State: \(currentState)" )
                .font(.title2)
                .foregroundColor(.blue)
                .padding()

            HStack(spacing: 20) {
                Button("Simulate Note On") {
                    stateMachine.handle(noteOn: true)
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(8)

                Button("Simulate Note Off") {
                    stateMachine.handle(noteOn: false)
                }
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(8)
            }

            Spacer()
        }
        .padding()
        .onAppear {
            stateMachine.onStateChanged = { newState in
                currentState = newState
                Logger.logStateChange(newState)
            }

            midiManager.onNoteReceived = { note, velocity, channel in
                Logger.logNote(note: note, velocity: velocity, channel: channel)
                stateMachine.handle(noteOn: velocity > 0)
            }
        }
    }
}

struct StateView_Previews: PreviewProvider {
    static var previews: some View {
        StateView()
    }
}