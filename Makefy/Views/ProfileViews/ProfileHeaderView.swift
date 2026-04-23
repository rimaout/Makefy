import SwiftUI

struct ProfileHeaderView: View {
    let user: UserModel
    let projectCount: Int
    let helpmeCount: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top, spacing: 16) {
                Image(user.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 86, height: 86)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.gray.opacity(0.28), lineWidth: 1))
                    .shadow(color: .black.opacity(0.08), radius: 14, x: 0, y: 6)

                VStack(alignment: .leading, spacing: 6) {
                    Text(user.name)
                        .font(.title2.bold())
                        .foregroundStyle(.primary)
                        .lineLimit(2)

                    Text("@\(user.username)")
                        .font(.headline)
                        .foregroundStyle(.secondary)

                    Text(user.description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineSpacing(3)
                        .lineLimit(3)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 0)
            }

            HStack(spacing: 10) {
                ProfileStatCard(
                    title: "Projects",
                    value: projectCount,
                    systemImage: "hammer.fill"
                )

                ProfileStatCard(
                    title: "Helpmes",
                    value: helpmeCount,
                    systemImage: "arrow.triangle.2.circlepath"
                )

                ProfileStatCard(
                    title: "Friends",
                    value: user.friends.count,
                    systemImage: "person.2.fill"
                )
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, minHeight: 250, alignment: .topLeading)
        .background {
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 1.0, green: 0.96, blue: 0.79),
                            Color(red: 1.0, green: 0.88, blue: 0.55)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        }
        .overlay {
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .stroke(Color.white.opacity(0.35), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.1), radius: 18, x: 0, y: 8)
    }
}

private struct ProfileStatCard: View {
    let title: String
    let value: Int
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: systemImage)
                .font(.headline)
                .foregroundStyle(.primary)

            Text("\(value)")
                .font(.title3.bold())
                .foregroundStyle(.primary)

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(.white.opacity(0.55), in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(Color.white.opacity(0.4), lineWidth: 1)
        }
    }
}