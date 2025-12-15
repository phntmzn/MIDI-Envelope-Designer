import Foundation

/// AHDSR Envelope
/// Represents an Attack, Hold, Decay, Sustain, Release envelope for MIDI notes
struct AHDSR {

    var attack: Double      // seconds
    var hold: Double        // seconds
    var decay: Double       // seconds
    var sustain: Double     // level (0-1)
    var release: Double     // seconds

    /// Compute envelope value at a given time
    /// - Parameters:
    ///   - time: current time in seconds
    ///   - noteOn: note-on time in seconds
    ///   - noteOff: note-off time in seconds
    /// - Returns: envelope value (0-1)
    func value(at time: Double, noteOn: Double, noteOff: Double) -> Double {
        if time < noteOn { return 0 }
        let t = time - noteOn

        // Attack phase
        if t < attack {
            return t / attack
        }
        // Hold phase
        else if t < attack + hold {
            return 1.0
        }
        // Decay phase
        else if t < attack + hold + decay {
            let decayTime = t - attack - hold
            return 1.0 - (1.0 - sustain) * (decayTime / decay)
        }
        // Sustain phase until noteOff
        else if time < noteOff {
            return sustain
        }
        // Release phase
        else {
            let releaseTime = time - noteOff
            if releaseTime > release { return 0 }
            return sustain * (1 - releaseTime / release)
        }
    }
}

// Example usage
let envelope = AHDSR(attack: 0.1, hold: 0.05, decay: 0.2, sustain: 0.7, release: 0.3)
let valueAtTime = envelope.value(at: 0.25, noteOn: 0.0, noteOff: 0.5)
print("Envelope value: \(valueAtTime)")
