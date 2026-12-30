import SwiftUI

struct GameView: View {
    @EnvironmentObject var playerGridViewModel: PlaneGridViewModel
    
    var body: some View {
        VStack {
            Text("Computer Skill Level: \(playerGridViewModel.computerSkill)")
            Spacer()
            Text("Show plane after kill: \(playerGridViewModel.showPlaneAfterKill)")
        }
    }
}

#Preview {
    GameView()
}
