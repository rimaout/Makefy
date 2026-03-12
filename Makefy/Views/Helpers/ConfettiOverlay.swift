import SwiftUI
import Swiftetti

/// Full-screen confetti overlay that fires two bursts — one from the bottom-left
/// and one from the bottom-right — angled upward toward the center.
/// Drop it as an `.overlay` on any root view and toggle `trigger` to fire.
struct ConfettiOverlay: View {
    @Binding var trigger: Bool

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                SwiftettiView(
                    trigger: $trigger,
                    settings: leftBurstSettings(in: geometry.size)
                )

                SwiftettiView(
                    trigger: $trigger,
                    settings: rightBurstSettings(in: geometry.size)
                )
            }
            .allowsHitTesting(false)
        }
    }

    // MARK: - Burst Settings

    private func leftBurstSettings(in size: CGSize) -> SwiftettiSettings {
        var settings = sharedBurstSettings(in: size)
        settings.burstX = 0.14                // horizontal origin: 14% from left edge
        settings.burstDirection = 292         // angle in degrees (270 = straight up, 292 = slightly right)
        return settings
    }

    private func rightBurstSettings(in size: CGSize) -> SwiftettiSettings {
        var settings = sharedBurstSettings(in: size)
        settings.burstX = 0.86                // horizontal origin: 86% from left edge
        settings.burstDirection = 248         // angle in degrees (270 = straight up, 248 = slightly left)
        return settings
    }

    private func sharedBurstSettings(in size: CGSize) -> SwiftettiSettings {
        var settings = SwiftettiSettings()

        // How many particles per burst, and the running total cap across all bursts
        settings.particleCount = 90
        settings.maxTotalParticles = 220

        // Vertical origin: near the bottom of the screen
        settings.burstY = size.height + 150
        // Launch speed range (pts/sec) — higher = particles fly further up
        settings.burstSpeedMin = 1700
        settings.burstSpeedMax = 3200
        // Cone width in degrees: particles are scattered randomly within ±(upwardBias/2) of burstDirection
        settings.upwardBias = 90

        // Downward acceleration (pts/sec²) and how long particles stay alive
        settings.gravity = 500
        settings.fallDurationBase = 3.0
        // Mass affects how much gravity pulls each particle
        settings.massMin = 0.7
        settings.massMax = 1.2
        // Drag slows horizontal motion; higher = quicker horizontal stop
        settings.dragMin = 0.9
        settings.dragMax = 1.4

        // Lateral wobble: amplitude (pts) controls how wide the side-to-side drift is
        settings.wobbleAmplitudeMin = 6
        settings.wobbleAmplitudeMax = 14
        // Wobble frequency (cycles/sec) controls how fast the side-to-side oscillation is
        settings.wobbleFrequencyMin = 2.5
        settings.wobbleFrequencyMax = 4.5
        // How quickly the wobble damps out over the particle's lifetime
        settings.wobbleDecay = 0.85

        // Particle size range in points
        settings.sizeMin = 6
        settings.sizeMax = 14
        // fadeStartPercent: fraction of lifetime before opacity starts dropping
        settings.fadeStartPercent = 0.72
        // fadeDuration: fraction of lifetime spent fading out
        settings.fadeDuration = 0.28

        settings.metallicEnabled = false      // no metallic sheen on particles
        settings.colorPalette = [.yellow, .red, .blue, .pink, .green, .purple]

        return settings
    }
}

#Preview {
    @Previewable @State var trigger = false

    ZStack {
        Color(.systemBackground).ignoresSafeArea()

        Button {
            trigger = true
        } label: {
            Label("Fire Confetti", systemImage: "party.popper.fill")
                .font(.headline)
                .padding(.horizontal, 24)
                .padding(.vertical, 14)
                .background(Color.accentColor, in: Capsule())
                .foregroundStyle(.white)
        }

        ConfettiOverlay(trigger: $trigger)
    }
}
