
import SwiftUI

struct TutorialsView: View {
    let videoEntryList: [VideoModel] = VideoModelRepository.create()
    var buttonHeight: CGFloat = 100
        
    // Two flexible columns with 1pt spacing
    private let columns = [
        GridItem(.flexible(), spacing: 1),
        GridItem(.flexible(), spacing: 1)
    ]
    
    var body: some View {
        GeometryReader { geometry in
            let gridWidth = (geometry.size.width / 3) * 2
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 1) {
                    ForEach(videoEntryList) { entry in
                        VideoYouTubeButton(entry: entry, height: buttonHeight)
                    }
                }
                .padding(1)
                // Centers the grid vertically when content is shorter than the screen
                .frame(minHeight: geometry.size.height)
            }
            // Sets the 2-column width (2/3 of screen)
            .frame(width: gridWidth)
            // Centers the ScrollView horizontally
            .frame(maxWidth: .infinity)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("string.tutorials")
                    .font(.system(size: 28, weight: .bold))
            }
        }
    }
    
}

#Preview {
    TutorialsView()
}
