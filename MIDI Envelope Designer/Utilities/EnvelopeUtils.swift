import Foundation

/// EnvelopeUtils
/// Helper functions for envelope calculations
struct EnvelopeUtils {

    /// Normalize a value to 0-1 range
    static func normalize(value: Double, min: Double, max: Double) -> Double {
        guard max != min else { return 0 }
        return (value - min) / (max - min)
    }

    /// Smooth an array of envelope points using simple moving average
    static func smooth(values: [Double], windowSize: Int = 3) -> [Double] {
        guard windowSize > 0 && values.count >= windowSize else { return values }
        var smoothed: [Double] = []
        for i in 0..<(values.count - windowSize + 1) {
            let window = values[i..<(i + windowSize)]
            smoothed.append(window.reduce(0, +) / Double(windowSize))
        }
        return smoothed
    }

    /// Generate linear interpolation between two points
    static func interpolate(from start: Double, to end: Double, steps: Int) -> [Double] {
        guard steps > 1 else { return [start, end] }
        let stepSize = (end - start) / Double(steps - 1)
        return (0..<steps).map { start + Double($0) * stepSize }
    }
}

// Example usage
let points = EnvelopeUtils.interpolate(from: 0, to: 1, steps: 5)
print("Interpolated points: \(points)")
