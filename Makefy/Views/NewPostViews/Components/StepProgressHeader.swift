import SwiftUI

struct StepProgressHeader: View {
    let title: String
    let currentStep: Int
    let totalSteps: Int
    let progress: Double
    
    private let minVisibleProgress: Double = 0.06 // Keep a small fill so the bar never appears empty

    // Bar Color Gradient
    private var progressTint: LinearGradient {
        LinearGradient(
            colors: [
                Color(uiColor: .systemBlue),
                Color(uiColor: .systemTeal)
            ],
            startPoint: .leading,
            endPoint: .trailing
        )
    }

    private var progressValue: Double {
        min(max(progress, minVisibleProgress), 1)
    }

    var body: some View {
        HStack(spacing: 10) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color(uiColor: .systemGray5))

                    Capsule()
                        .fill(progressTint)
                        .frame(width: max(geometry.size.width * progressValue, 2))
                }
            }
            .frame(height: 6)
            .animation(.easeInOut(duration: 0.25), value: progressValue)

            Text("Step \(currentStep) of \(totalSteps)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(Color(uiColor: .systemGroupedBackground))
        
        .accessibilityElement(children: .combine)
        .accessibilityLabel(Text("\(title), step \(currentStep) of \(totalSteps)"))
    }
}
