
import SwiftUI

struct InfoView: View {
    let entries: [AboutEntryModel] = AboutEntryRepository.create(version: "0.1")

        var body: some View {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(entries) { entry in
                        AboutEntryRow(entry: entry)
                    }
                }
                .padding(.horizontal)
            }
        }
}

#Preview {
    InfoView()
}
