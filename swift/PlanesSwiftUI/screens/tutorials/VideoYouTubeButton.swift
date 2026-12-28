import SwiftUI

struct VideoYouTubeButton: View {
    let entry: VideoModel
    var height: CGFloat = 100
    
    // Replaces LocalContext + YouTubeUtils to open URLs natively in iOS
    @Environment(\.openURL) private var openURL
    
    // Replaces LocalConfiguration to automatically react to device language changes
    @Environment(\.locale) private var locale
    
    private var isGerman: Bool {
        locale.language.languageCode?.identifier.lowercased() == "de"
    }
    
    var body: some View {
        Button(action: openVideoLink) {
                Text(entry.videoName)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(8)
                    // Fills the column width and uses the passed-in height
                    .frame(maxWidth: .infinity)
                    .frame(height: height)
                    .background(Color(uiColor: .secondarySystemBackground),
                        in: RoundedRectangle(cornerRadius: 12))
                    .contentShape(RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
    }
    
    private func openVideoLink() {
        let linkString = isGerman ? entry.youtubeLinkGerman : entry.youtubeLink
        if let url = URL(string: linkString) {
            // Automatically opens the YouTube app if installed, or falls back to Safari
            openURL(url)
        }
    }
}


