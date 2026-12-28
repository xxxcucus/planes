import Foundation
import Combine
import SwiftUI

class PreferencesViewModel: ObservableObject {
    @AppStorage("computerSkill") var computerSkill: SkillLevel = SkillLevel.easy
    @AppStorage("showPlaneAfterKill") var showPlaneAfterKill: Bool = true
}
