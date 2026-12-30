import Foundation
import Combine
import SwiftUI

class PlaneGridViewModel: ObservableObject {
    let planeRound: PlaneRound
    
    var computerSkill : SkillLevel {
        planeRound.roundOptions.computerSkillLevel
    }
    
    var showPlaneAfterKill : Bool {
        planeRound.roundOptions.showPlaneAfterKill
    }
    
    init(planeRound: PlaneRound) {
        self.planeRound = planeRound
    }
    
    
}
