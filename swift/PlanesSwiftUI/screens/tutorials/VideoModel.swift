import Foundation

struct VideoModel : Identifiable {
    let id = UUID()
    let videoName: String
    let videoDescription: String
    let youtubeLink: String
    let youtubeLinkGerman: String
}


