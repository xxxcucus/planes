import SwiftUI
import Playgrounds

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack {
                NavigationLink("string.singleplayergame",destination: GameView())
                NavigationLink("string.info",destination: InfoView())
                NavigationLink("string.tutorials", destination: TutorialsView())
                NavigationLink("string.options", destination: SettingsView())
            }.padding()
        }
    }
}

#Preview {
    ContentView()
}

