import Foundation

struct AboutEntryModel : Identifiable {
    let id = UUID()
    let title: String
    let text: String
    let hasButton: Bool
    let textButton: String
    let linkButton: String
}

