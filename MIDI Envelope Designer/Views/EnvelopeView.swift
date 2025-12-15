import SwiftUI

struct EnvelopeView: View {

    @State private var attack: Double = 0.1
    @State private var hold: Double = 0.05
    @State private var decay: Double = 0.2
    @State private var sustain: Double = 0.7
    @State private var release: Double = 0.3

    var body: some View {
        VStack(spacing: 20) {
            Text("MIDI Envelope Designer")
                .font(.largeTitle)
                .bold()
                .padding()

            VStack(spacing: 10) {
                SliderView(label: "Attack", value: $attack, range: 0...2)
                SliderView(label: "Hold", value: $hold, range: 0...2)
                SliderView(label: "Decay", value: $decay, range: 0...2)
                SliderView(label: "Sustain", value: $sustain, range: 0...1)
                SliderView(label: "Release", value: $release, range: 0...2)
            }
            .padding()

            EnvelopeGraphView(attack: attack, hold: hold, decay: decay, sustain: sustain, release: release)
                .frame(height: 200)
                .padding()

            Spacer()
        }
        .padding()
    }
}

// Simple slider with label
struct SliderView: View {
    let label: String
    @Binding var value: Double
    let range: ClosedRange<Double>

    var body: some View {
        VStack {
            HStack {
                Text(label)
                Spacer()
                Text(String(format: "%.2f", value))
            }
            Slider(value: $value, in: range)
        }
    }
}

// Graphical representation of envelope
struct EnvelopeGraphView: View {
    let attack: Double
    let hold: Double
    let decay: Double
    let sustain: Double
    let release: Double

    var body: some View {
        GeometryReader { geo in
            Path { path in
                let width = geo.size.width
                let height = geo.size.height

                let total = attack + hold + decay + release + 0.0001
                var x: CGFloat = 0
                let y0 = height

                // Attack
                path.move(to: CGPoint(x: x, y: y0))
                x += CGFloat(attack / total) * width
                path.addLine(to: CGPoint(x: x, y: 0))

                // Hold
                x += CGFloat(hold / total) * width
                path.addLine(to: CGPoint(x: x, y: 0))

                // Decay
                x += CGFloat(decay / total) * width
                let sustainY = height * (1 - CGFloat(sustain))
                path.addLine(to: CGPoint(x: x, y: sustainY))

                // Sustain - horizontal until start of release
                x += CGFloat(0.2 / total) * width
                path.addLine(to: CGPoint(x: x, y: sustainY))

                // Release
                x += CGFloat(release / total) * width
                path.addLine(to: CGPoint(x: x, y: y0))
            }
            .stroke(Color.blue, lineWidth: 2)
        }
    }
}

struct EnvelopeView_Previews: PreviewProvider {
    static var previews: some View {
        EnvelopeView()
    }
}
