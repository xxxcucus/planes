import SwiftUI

struct GridSquareBoardEditing: View {
    let width: CGFloat
    let backgroundColor: Color
    
    // Optional properties to support both versions
    var selectedPlane: Int? = nil
    var annotation: Int? = nil
    var index: Int? = nil
    var onClick: ((Int) -> Void)? = nil
    
    var body: some View {
        Group {
            if let annotation = annotation, let selectedPlane = selectedPlane {
                // Version 2: Gradient square with plane/annotation logic
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [resolvedSquareColor(annotation: annotation, selectedPlane: selectedPlane), Color(hex: 0x81C784)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .onTapGesture {
                        if let index = index {
                            onClick?(index)
                        }
                    }
            } else {
                // Version 1: Simple square with red border
                Rectangle()
                    .fill(backgroundColor)
                    .overlay(
                        Rectangle()
                            .strokeBorder(Color.red, lineWidth: 3)
                    )
            }
        }
        .frame(width: width, height: width)
    }
    
    private func resolvedSquareColor(annotation: Int, selectedPlane: Int) -> Color {
        let planeOverlapColor = Color.red
        let cockpitColor = Color.blue
        let selectedPlaneColor = Color.black
        let firstPlaneColor = Color(red: 80/255, green: 80/255, blue: 80/255)
        let secondPlaneColor = Color(red: 120/255, green: 120/255, blue: 120/255)
        let thirdPlaneColor = Color(red: 160/255, green: 160/255, blue: 160/255)
        
        switch annotation {
            case -1:
                return planeOverlapColor
            case -2:
                return cockpitColor
            case selectedPlane + 1:
                return selectedPlaneColor
            case 1:
                return firstPlaneColor
            case 2:
                return secondPlaneColor
            case 3:
                return thirdPlaneColor
            default:
                return backgroundColor
        }
    }
}


