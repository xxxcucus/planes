import Foundation

class PlaneGrid {
    var rowNo: Int
    var colNo: Int
    var planeNo: Int
    var isComputer: Bool

    var planes: [Plane] = [] {
        //automatically also called when savePlane
        didSet {
            guesses.removeAll()
            _ = computePlanePointsList()
        }
    }

    var guesses: [GuessPoint] = []
    var isPlaneOutsideGrid: Bool = false

    // Internal access allows direct manipulation in unit tests
    var planePoints: [Coordinate2D] = []
    private var planePointsAnnotations: [Int] = []
    private(set) var doPlanesOverlap: Bool = false

    init(rowNo: Int, colNo: Int, planeNo: Int, isComputer: Bool) {
        self.rowNo = rowNo
        self.colNo = colNo
        self.planeNo = planeNo
        self.isComputer = isComputer
        initGrid()
    }

    func initGrid() {
        resetGrid()
        _ = initGridByAutomaticGeneration()
        _ = computePlanePointsList()
    }

    func resetGrid() {
        planes.removeAll()
        planePointsAnnotations.removeAll()
        planePoints.removeAll()
        guesses.removeAll()
    }

    func searchPlane(plane: Plane) -> Int? {
        planes.firstIndex(of: plane)
    }

    func searchPlane(row: Int, col: Int) -> Int? {
        planes.firstIndex { $0.row == row && $0.col == col }
    }


    func savePlane(plane: Plane) -> Bool {
        guard !planes.contains(plane) else {
            return false
        }
        planes.append(plane)
        return true
    }

    func removePlane(plane: Plane) {
        planes.removeAll { $0 == plane }
    }

    func removePlane(idx: Int) -> Plane? {
        guard planes.indices.contains(idx) else {
            return nil
        }
        return planes.remove(at: idx)
    }

    func getPlane(pos: Int) -> Plane? {
        planes.indices.contains(pos) ? planes[pos] : nil
    }

    func getPlanePoints(pos: Int) -> [Coordinate2D]? {
        planes.indices.contains(pos) ? planes[pos].planePoints() : nil
    }

    func addGuess(gp: GuessPoint) {
        guesses.append(gp)
    }

    func isPointOnPlane(row: Int, col: Int) -> (isOnPlane: Bool, index: Int?) {
        let idx = planePoints.firstIndex(of: Coordinate2D(x: row,y: col))
        return (idx != nil, idx)
    }

    func computePlanePointsList() -> Bool {
        planePoints.removeAll()
        planePointsAnnotations.removeAll()
        var noOverlap = true
        isPlaneOutsideGrid = false

        for (i, plane) in planes.enumerated() {
            let ppi = PlanePointIterator(pl: plane)
            var isHead = true
            
            while (ppi.hasNext()) {
                let qp = ppi.next()
                if !isPointInGrid(qp: qp) {
                    isPlaneOutsideGrid = true
                }
                let annotation = generateAnnotation(planeIndex: i, isHead: isHead)
                let (isOnPlane, existingIdx) = isPointOnPlane(row: qp.x, col: qp.y)
                if !isOnPlane {
                    planePoints.append(qp)
                    planePointsAnnotations.append(annotation)
                } else if let idx = existingIdx {
                    noOverlap = false
                    planePointsAnnotations[idx] |= annotation
                }
                isHead = false
            }
        }

        doPlanesOverlap = !noOverlap
        return noOverlap
    }

    func getGuessResult(qp: Coordinate2D) -> GuessType {
        if isPointHead(row: qp.x, col: qp.y) {
            return .dead
        }
        if isPointOnPlane(row: qp.x, col: qp.y).isOnPlane {
            return .hit
        }
        return .miss
    }

    func rotatePlane(idx: Int) -> Bool {
        guard planes.indices.contains(idx) else { return false }
        planes[idx].rotate()
        _ = computePlanePointsList()
        return true
    }

    func movePlaneUpwards(idx: Int) -> Bool {
        guard planes.indices.contains(idx) else { return false }
        guard planes[idx].translateWhenHeadPosValid(offsetX: 0, offsetY: -1, row: rowNo, col: colNo)
                else { return false }
        _ = computePlanePointsList()
        return true
    }

    func movePlaneDownwards(idx: Int) -> Bool {
        guard planes.indices.contains(idx) else { return false }
        guard planes[idx].translateWhenHeadPosValid(offsetX: 0, offsetY: 1, row: rowNo, col: colNo)
                else { return false }
        _ = computePlanePointsList()
        return true
    }


    func movePlaneLeft(idx: Int) -> Bool {
        guard planes.indices.contains(idx) else { return false }
        guard planes[idx].translateWhenHeadPosValid(offsetX: -1, offsetY: 0, row: rowNo, col: colNo)
                else { return false }
        _ = computePlanePointsList()
        return true
    }

    func movePlaneRight(idx: Int) -> Bool {
        guard planes.indices.contains(idx) else { return false }
        guard planes[idx].translateWhenHeadPosValid(offsetX: 1, offsetY: 0, row: rowNo, col: colNo)
                else { return false }
        _ = computePlanePointsList()
        return true
    }


    private func isPointInGrid(qp: Coordinate2D) -> Bool {
        (0..<colNo).contains(qp.x) && (0..<rowNo).contains(qp.y)
    }

    private func isPointHead(row: Int, col: Int) -> Bool {
        searchPlane(row: row, col: col) != nil
    }

    private func isPlanePosValid(plane: Plane) -> Bool {
        plane.isPositionValid(row: rowNo, col: colNo)
    }

    func generateAnnotation(planeIndex: Int, isHead: Bool) -> Int {
        1 << (2 * planeIndex + (isHead ? 1 : 0))
    }

    func getPlanePointAnnotation(idx: Int) -> Int {
        planePointsAnnotations[idx]
    }

    func decodeAnnotation(annotation: Int) -> [Int] {
        var result: [Int] = []
        for i in 0..<planeNo {
            if ((0x1 << (2 * i)) & annotation) > 0 { result.append(i) }
            if ((0x2 << (2 * i)) & annotation) > 0 { result.append(-i - 1) }
        }
        return result
    }


    private func initGridByAutomaticGeneration() -> Bool {
        // Equivalent imperative loop:
        var possiblePositions: [Plane] = []
        for r in 0..<rowNo {
            for c in 0..<colNo {
                for orient in Orientation.allCases {
                    possiblePositions.append(Plane(row: r, col: c, orient: orient))
                }
            }
        }


        for _ in 0..<planeNo {
            
            //TODO: removePlane and savePlane are side effects - will this work ?
            possiblePositions.removeAll { plane in
                if !isPlanePosValid(plane: plane) || !savePlane(plane: plane) {
                    return true
                }
                let isValidConfig = computePlanePointsList()
                removePlane(plane: plane)
                return !isValidConfig
            }

            guard let chosenPlane = possiblePositions.randomElement() else {
                return false
            }
            _ = savePlane(plane: chosenPlane)
        }
        return true
    }

    func initGridByUser(userPlanes: Plane...) -> Bool {
        guard planeNo == userPlanes.count else { return false }
        resetGrid()
        for plane in userPlanes {
            if !savePlane(plane: plane) {
                return false
            }
        }
        return computePlanePointsList()
    }

    func initGridByUser(
        plane1X: Int, plane1Y: Int, plane1Orient: Orientation,
        plane2X: Int, plane2Y: Int, plane2Orient: Orientation,
        plane3X: Int, plane3Y: Int, plane3Orient: Orientation
    ) -> Bool {
        initGridByUser(userPlanes:
            Plane(row: plane1X, col: plane1Y, orient: plane1Orient),
            Plane(row: plane2X, col: plane2Y, orient: plane2Orient),
            Plane(row: plane3X, col: plane3Y, orient: plane3Orient)
        )
    }
}
