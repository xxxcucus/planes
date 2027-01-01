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
    
    //number of rows and columns
    var rowNo: Int = 10
    var colNo: Int = 10
    //number of planes
    var planeNo: Int = 3
    var isComputer: Bool
    
    @Published var selectedPlane = 0

    //list of plane objects for the grid
    @Published var planeList : [Plane] = []

    //list of all points on the planes
    @Published var listPlanePoints : [Coordinate2D] = []

    //whether planes overlap. is computed every time the plane points are computed again.
    @Published var planesOverlap : Bool = false

    //whether a plane is outside of the grid
    @Published var isPlaneOutsideGrid : Bool = false

    ///for QML
    @Published var listPlanePointsAnnotations : [Int] = []

    //the following annotations should exist
    //00000001 - belonging to plane 1
    //00000010 - head of plane 1
    //00000100 - belonging to plane 2
    //00001000 - head of plane 2
    //00010000 - belonging to plane 3
    //00100000 - head of plane 3

    @Published var guesses : [GuessPoint] = []
    
    init(planeRound: PlaneRound, isComputer: Bool) {
        self.planeRound = planeRound
        self.isComputer = isComputer
    }
    
    func getGuessAtPosition(row: Int, col: Int) -> GuessPoint? {
        guesses.first { $0.row == row && $0.col == col }
    }
    
    func getGuessAtIndex(idx: Int) -> GuessPoint? {
        if (idx < 0 || idx >= guesses.count) {
            return nil
        }

        return guesses[idx]
    }
    
    func doneEditing() {
        planeRound.doneClicked()
    }

    func cancelRound() {
        planeRound.cancelRound()
    }
    
    func getAnnotation(idx: Int) -> Int? {
        if (idx < 0 || idx >= listPlanePointsAnnotations.count) {
            return nil
        }
        
        return listPlanePointsAnnotations[idx]
    }
    
    func setSelectedPlane(row: Int, col: Int) {
        let pointOnPlane = isPointOnPlane(row: col, col: row)
        if let idx = pointOnPlane {
            if let annotation = getAnnotation(idx: idx) {
                let planesIdx = decodeAnnotation(annotation: annotation)
                if (!planesIdx.isEmpty) {
                    if planesIdx[0] >= 0 {
                        selectedPlane = planesIdx[0]
                    } else {
                        selectedPlane = -planesIdx[0] - 1
                    }
                }
            }
        }
    }
    
    //returns whether a point is on a plane or not
    //additionally it returns the position of the point on the plane
    func isPointOnPlane(row: Int, col: Int) -> Int? {
        listPlanePoints.firstIndex(of: Coordinate2D(x: row, y: col))
    }
    
    func decodeAnnotation(annotation: Int) -> [Int] {
        var retVal: [Int] = []
        for i in 0...planeNo {
            let mask1 = 0x1 << (2 * i)
            let mask2 = 0x2 << (2 * i)
            if (mask1 & annotation) > 0 {
                retVal.append(i)
            }
            if (mask2 & annotation) > 0 {
                retVal.append(-i - 1)
            }
        }
        return retVal
    }
    
}
