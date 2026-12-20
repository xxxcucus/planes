//
//  InfoView.swift
//  PlanesSwiftUI
//
//  Created by Cristian Cucu on 08.12.26.
//

import SwiftUI

struct InfoView: View {
    let entries: [AboutEntryModel] = AboutEntryRepository.create(version: "0.1")

        var body: some View {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(entries.indices, id: \.self) { index in
                        AboutEntryRow(entry: entries[index])
                    }
                }
                .padding(.horizontal)
            }
        }
}

#Preview {
    InfoView()
}
