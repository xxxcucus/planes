import SwiftUI

struct AboutEntryRow: View {
    let entry: AboutEntryModel
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(entry.title)
                .font(.headline) //MaterialTheme.typography.titleMedium

            Text(entry.text)
                .font(.subheadline) //MaterialTheme.typography.bodyMedium

            if entry.hasButton, let url = URL(string: entry.linkButton) {
                Button(action: {
                    openURL(url)
                }) {
                    Text(entry.textButton)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                }
                .background(Color.accentColor) //MaterialTheme.colorScheme.primary
                .foregroundColor(.white) // MaterialTheme.colorScheme.onPrimary
                .clipShape(Capsule()) // Forma standard a butoanelor Material 3
                .frame(maxWidth: .infinity, alignment: .trailing) // Modifier.align(Alignment.End)
            }
        }
        .padding(4)
        .frame(maxWidth: .infinity, alignment: .leading) // fillMaxWidth()
        .background(Color(.systemBackground)) // MaterialTheme.colorScheme.background
    }
}

