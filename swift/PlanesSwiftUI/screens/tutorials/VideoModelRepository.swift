
import Foundation
struct VideoModelRepository {
    static func create() -> [VideoModel] {
    
        let guessingVideoModel = VideoModel(
            videoName: String(localized: "string.guessingplanestutorial"),
            videoDescription: String(localized: "string.video_guessing_description"),
            youtubeLink: "https://youtu.be/CAxSPp2h_Vo",
            youtubeLinkGerman: "https://youtu.be/vAcUF4v5Ub4")
        let positioningVideoModel = VideoModel(
            videoName: String(localized: "string.positioningplanestutorial"),
            videoDescription: String(localized: "string.video_positioning_description"),
            youtubeLink: "https://youtu.be/qgL0RdwqBRY",
            youtubeLinkGerman: "https://youtu.be/e26gxqhjt6Q"
            )
        let singlePlayerVideoModel = VideoModel(
            videoName: String(localized: "string.singleplayertutorial"),
            videoDescription: String(localized: "string.video_singleplayer_description"),
            youtubeLink: "https://youtu.be/N2Cg8eflCxM",
            youtubeLinkGerman: "https://youtube.com/shorts/MibHWSEeKPs")
        let multiPlayerVideoModel = VideoModel(
            videoName: String(localized: "string.multiplayertutorial"),
            videoDescription: String(localized: "string.video_multiplayer_description"),
            youtubeLink: "https://youtu.be/mlSvZREBTwA",
            youtubeLinkGerman: "https://youtu.be/T23j9kecZgo")
        
        return [
            guessingVideoModel,
            positioningVideoModel,
            singlePlayerVideoModel,
            multiPlayerVideoModel
        ]
    }
}

