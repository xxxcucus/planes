
import SwiftUI

struct InfoView: View {
    let entries: [AboutEntryModel] = AboutEntryRepository.create(version: "0.1")

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(entries) { entry in
                        AboutEntryRow(entry: entry)
                    }
                }
                .padding(.horizontal)
                .frame(maxWidth: .infinity, minHeight: geometry.size.height)
            }
        }.toolbar {
            ToolbarItem(placement: .principal) {
                Text("string.about")
                    .font(.system(size: 28, weight: .bold))
            }
        }
    }
}

#Preview {
    InfoView()
}
