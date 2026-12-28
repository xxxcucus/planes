
import SwiftUI

struct SettingsView: View {
    
    // Assumes your ViewModel conforms to ObservableObject (or uses @Observable)
    @ObservedObject var optionsViewModel: PreferencesViewModel
    //var planeRound: PlaneRound
    
    var body: some View {
       
        // Equivalent to stringArrayResource(R.array...)
        let computerSkillsArray = [
            String(localized: "string.skill_beginner"),
            String(localized: "string.skill_intermediate"),
            String(localized: "string.skill_expert")
        ]
        
        let yesNoOptionsArray = [
            String(localized: "string.option_yes"),
            String(localized: "string.option_no")
        ]

        GeometryReader { geometry in
            ScrollView(.vertical) {
                VStack(alignment: .center) {
                    Spacer()

                    // Computer Skill Section
                    VStack {
                        Text(String(localized: "string.computer_skill"))
                            .font(.headline) // Equivalent to MaterialTheme.typography.titleMedium
                            .padding(5)
                            .frame(maxWidth: .infinity, alignment: .center)

                        ForEach(0..<computerSkillsArray.count, id: \.self) { index in
                            CheckBoxOptionView(
                                text: computerSkillsArray[index],
                                selected: optionsViewModel.computerSkill.rawValue == index,
                                onClickAction: {
                                    if let selectedSkill = SkillLevel(rawValue: index) {
                                        optionsViewModel.computerSkill = selectedSkill
                                    }
                                    //planeRound.setComputerSkill(index)
                                }
                            )
                        }
                    }
                    .padding(.leading, 15)
                    .padding(.top, 10)

                    Spacer()

                    // Show Plane After Kill Section
                    VStack {
                        Text(String(localized: "string.show_plane_after_kill"))
                            .font(.headline)
                            .padding(5)
                            .frame(maxWidth: .infinity, alignment: .center)

                        CheckBoxOptionView(
                            text: yesNoOptionsArray[0],
                            selected: optionsViewModel.showPlaneAfterKill,
                            onClickAction: {
                                optionsViewModel.showPlaneAfterKill = true
                                //planeRound.setShowPlaneAfterKill(true)
                            }
                        )

                        CheckBoxOptionView(
                            text: yesNoOptionsArray[1],
                            selected: !optionsViewModel.showPlaneAfterKill,
                            onClickAction: {
                                optionsViewModel.showPlaneAfterKill = false
                                //planeRound.setShowPlaneAfterKill(false)
                            }
                        )
                    }
                    .padding(.leading, 15)
                    .padding(.top, 10)

                    Spacer()
                }
                // Forces VStack to fill at least the screen height so Spacers mimic Arrangement.SpaceEvenly
                .frame(minHeight: geometry.size.height)
                .frame(maxWidth: .infinity)
                .padding(.leading, 15)
            }
        }.toolbar {
            ToolbarItem(placement: .principal) {
                Text("string.options")
                    .font(.system(size: 28, weight: .bold))
            }
        }
    }
        
}

