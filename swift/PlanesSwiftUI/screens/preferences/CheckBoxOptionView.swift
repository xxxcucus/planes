import SwiftUI

struct CheckBoxOptionView: View {
    let text: String
    let selected: Bool
    let onClickAction: () -> Void

    var body: some View {
        Button(action: onClickAction) {
            Text(text)
                .font(.body) // Equivalent to MaterialTheme.typography.bodyLarge
                .multilineTextAlignment(.center)
                .foregroundColor(selected ? Color.primary : Color.secondary) // Replace with your custom theme colors
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8) // Optional: added for visual breathing room
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(selected ? Color.purple : Color.clear, lineWidth: 4) // Replace Color.purple with your tertiary color
                )
                .clipShape(Capsule()) // Equivalent to 50% corner radius on all corners
        }
        .buttonStyle(.plain) // Prevents default iOS blue tint/highlight behavior
        .containerRelativeFrame(.horizontal) { length, _ in
            length * 0.75 // Equivalent to fillMaxWidth(fraction = 0.75f)
        }
    }
}


