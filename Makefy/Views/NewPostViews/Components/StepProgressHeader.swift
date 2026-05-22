import SwiftUI

struct StepProgressHeader: View {
    let title: String
    let currentStep: Int
    let totalSteps: Int
    let progress: Double

    private var progressValue: Double {
        min(max(progress, 0), 1)
    }

    var body: some View {
        HStack(spacing: 10) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)

            ProgressView(value: progressValue)
                .progressViewStyle(.linear)
                .animation(.easeInOut(duration: 0.25), value: progressValue)
                .frame(maxWidth: .infinity)

            Text("\(currentStep)/\(totalSteps)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(Color(uiColor: .systemGroupedBackground))
        .overlay(alignment: .bottom) {
            //Divider()
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(Text("\(title), step \(currentStep) of \(totalSteps)"))
    }
}
