import Foundation
import Combine
import SwiftUI

class PreferencesViewModel: ObservableObject {
    let planeRound: PlaneRound
    
    @AppStorage("computerSkill") var computerSkill: SkillLevel = SkillLevel.easy {
        didSet {
            saveToPlaneRound()
        }
    }
    @AppStorage("showPlaneAfterKill") var showPlaneAfterKill: Bool = true {
        didSet {
            saveToPlaneRound()
        }
    }
    
    init(planeRound: PlaneRound) {
        self.planeRound = planeRound
    }
    
    func saveToPlaneRound() {
        planeRound.roundOptions.computerSkillLevel = computerSkill
        planeRound.roundOptions.showPlaneAfterKill = showPlaneAfterKill
    }
}
