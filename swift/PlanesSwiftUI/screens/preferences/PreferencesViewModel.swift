import Foundation
import Combine

class PreferencesViewModel: ObservableObject {
    @Published var computerSkill: SkillLevel = SkillLevel.easy
    @Published var showPlaneAfterKill: Bool = true
}
