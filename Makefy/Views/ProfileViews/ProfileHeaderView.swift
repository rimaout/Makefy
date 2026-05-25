import SwiftUI

struct ProfileHeaderView: View {
    let user: UserModel
    let projectCount: Int
    let helpmeCount: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 12) {
                ProfileAvatarView(imageName: user.imageName)

                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 4) {
                        Text(user.name)
                            .font(.title2.bold())
                            .foregroundStyle(.primary)
                        Text("@\(user.username)")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                    }
                    .lineLimit(2)

                    Text(user.description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineSpacing(3)
                        .lineLimit(5)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 0)
            }

            HStack(spacing: 10) {
                statItem(title: "Projects", value: projectCount, systemImage: "hammer.fill", color: .accentColor)
                statItem(title: "Helpmes", value: helpmeCount, systemImage: "arrow.triangle.2.circlepath", color: .teal)
                statItem(title: "Friends", value: user.friends.count, systemImage: "person.2.fill", color: .purple)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .topLeading)
    }

    private func statItem(title: String, value: Int, systemImage: String, color: Color) -> some View {
        VStack(spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: systemImage)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(color)
                    .frame(width: 22, height: 22)
                    .padding(5)
                    .background(color.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 7))

                Text("\(value)")
                    .font(.title3.bold())
                    .foregroundStyle(.primary)
            }
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct ProfileAvatarView: View {
    let imageName: String
    var size: CGFloat = 86

    var body: some View {
        ZStack {
            Circle()
                .fill(Color.accentColor.opacity(0.18))
                .frame(width: size * 1.16, height: size * 1.16)
                .blur(radius: size * 0.28)
                .offset(x: -6, y: -2)

            Circle()
                .fill(Color.teal.opacity(0.18))
                .frame(width: size, height: size)
                .blur(radius: size * 0.23)
                .offset(x: 8, y: 4)

            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: size, height: size)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.primary.opacity(0.12), lineWidth: 1))
        }
    }
}
