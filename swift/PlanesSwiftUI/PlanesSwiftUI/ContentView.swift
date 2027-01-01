import SwiftUI
import Playgrounds

struct ContentView: View {
    
    @StateObject var optionsViewModel: PreferencesViewModel
    @StateObject var playerGridViewModel: PlaneGridViewModel
    
    init() {
        let planeRound = PlaneRound(rowNo: 10, colNo: 10, planeNo: 3)
        _optionsViewModel = StateObject(wrappedValue: PreferencesViewModel(planeRound: planeRound))
        _playerGridViewModel = StateObject(wrappedValue: PlaneGridViewModel(planeRound: planeRound, isComputer: false))
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                NavigationLink("string.singleplayergame",destination: GameView())
                NavigationLink("string.info",destination: InfoView())
                NavigationLink("string.tutorials", destination: TutorialsView())
                NavigationLink("string.options", destination: SettingsView())
            }.padding(.horizontal)
            .navigationTitle("") // Title for the main screen
        }.environmentObject(optionsViewModel)
            .environmentObject(playerGridViewModel)
    }
}

#Preview {
    ContentView()
}

