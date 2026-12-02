import SwiftUI

struct VUMeter: View {
    var level: () -> Float = { 0 }
    var isActive = false

    private static let thresholds: [Float] = [-40, -30, -20, -14, -10, -6, -3, 0].map { powf(10, $0 / 20) }

    var body: some View {
        TimelineView(.animation(minimumInterval: DesignTokens.Timing.vuMeterUpdateInterval, paused: !isActive)) { _ in
            let output = level()
            VStack(spacing: 1) {
                ForEach(Self.thresholds.indices.reversed(), id: \.self) { index in
                    RoundedRectangle(cornerRadius: 0.5)
                        .fill(output >= Self.thresholds[index] ? DesignTokens.Colors.vuGreen : DesignTokens.Colors.vuUnlit)
                }
            }
        }
        .frame(width: 10, height: DesignTokens.Dimensions.rowContentHeight - 4)
        .accessibilityHidden(true)
    }
}
