import SwiftUI
import Playgrounds

struct ContentView: View {
    
    @StateObject var optionsViewModel: PreferencesViewModel = PreferencesViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                NavigationLink("string.singleplayergame",destination: GameView())
                NavigationLink("string.info",destination: InfoView())
                NavigationLink("string.tutorials", destination: TutorialsView())
                NavigationLink("string.options", destination: SettingsView(optionsViewModel: optionsViewModel))
            }.padding(.horizontal)
            .navigationTitle("") // Title for the main screen
        }
    }
}

#Preview {
    ContentView()
}

