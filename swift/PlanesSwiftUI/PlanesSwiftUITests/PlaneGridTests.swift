
import Testing

@Test func saveSearchPlane() async throws {
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    let pl1 = Plane(row: rows / 2, col: 0, orient: Orientation.northSouth)
    #expect(pl1.isPositionValid(row: rows, col: cols))
    let pl2 = Plane(row: 0, col: 6, orient: Orientation.eastWest)
    #expect(pl2.isPositionValid(row: rows, col:  cols))
    let pl3 = Plane(row: 6, col: 6, orient: Orientation.eastWest)
    #expect(pl3.isPositionValid(row: rows, col: cols))
    _ = grid.savePlane(plane: pl1)
    _ = grid.savePlane(plane: pl2)
    _ = grid.savePlane(plane: pl3)
    #expect(grid.searchPlane(plane: pl1) == 0)
    #expect(grid.searchPlane(plane: pl2) == 1)
    #expect(grid.searchPlane(plane: pl3) == 2)
    #expect(grid.searchPlane(row: 0, col: 0) == nil)
    #expect(grid.searchPlane(row: pl1.row, col: pl1.col) == 0)
    #expect(grid.searchPlane(row: pl2.row, col: pl2.col) == 1)
    #expect(grid.searchPlane(row: pl3.row, col: pl3.col) == 2)
}


@Test func removeSearchPlane() async throws {
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    let pl1 = Plane(row: rows / 2, col: 0, orient: Orientation.northSouth)
    #expect(pl1.isPositionValid(row: rows, col: cols))
    let pl2 = Plane(row: 0, col: 6, orient: Orientation.eastWest)
    #expect(pl2.isPositionValid(row: rows, col:  cols))
    let pl3 = Plane(row: 6, col: 6, orient: Orientation.eastWest)
    #expect(pl3.isPositionValid(row: rows, col: cols))
    _ = grid.savePlane(plane: pl1)
    _ = grid.savePlane(plane: pl2)
    _ = grid.savePlane(plane: pl3)
    
    let result = grid.removePlane(idx: 0)
    #expect(result != nil)
    #expect(result! == pl1)
    #expect(grid.searchPlane(plane: pl2) == 0)
    #expect(grid.searchPlane(plane: pl3) == 1)
    #expect(grid.searchPlane(plane: pl1) == nil)
    grid.removePlane(plane: pl2)
    #expect(grid.searchPlane(plane: pl2) == nil)
    #expect(grid.searchPlane(plane: pl3) == 0)
}

@Test func isPointOnPlane1() async throws {
    
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    var coordinateVector : [Coordinate2D] = []
    coordinateVector.append(Coordinate2D(x: 0, y: 0))
    coordinateVector.append(Coordinate2D(x: 0, y: 1))
    grid.planePoints = coordinateVector
    #expect(grid.isPointOnPlane(row: 0, col: 0).isOnPlane)
    #expect(grid.isPointOnPlane(row: 0, col: 0).index == 0)
    #expect(grid.isPointOnPlane(row: 0, col: 1).isOnPlane)
    #expect(grid.isPointOnPlane(row: 0, col: 1).index == 1)
    #expect(!grid.isPointOnPlane(row: 0, col: 2).isOnPlane)
    
}


@Test func isPointOnPlane() async throws {
    
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    var coordinateVector : [Coordinate2D] = []
    coordinateVector.append(Coordinate2D(x: 0, y: 0))
    coordinateVector.append(Coordinate2D(x: 0, y: 1))
    grid.planePoints = coordinateVector
    #expect(grid.isPointOnPlane(row: 0, col: 0).isOnPlane)
    #expect(grid.isPointOnPlane(row: 0, col: 0).index == 0)
    #expect(grid.isPointOnPlane(row: 0, col: 1).isOnPlane)
    #expect(grid.isPointOnPlane(row: 0, col: 1).index == 1)
    #expect(!grid.isPointOnPlane(row: 0, col: 2).isOnPlane)
    
}

@Test func computePlanePointListNoOverlapAllInsideGrid() async throws {
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    let pl1 = Plane(row: rows / 2, col: 0, orient: Orientation.northSouth)
    let pl2 = Plane(row: 0, col: 6, orient: Orientation.eastWest)
    let pl3 = Plane(row: 6, col: 6, orient: Orientation.eastWest)
    _ = grid.savePlane(plane: pl1)
    _ = grid.savePlane(plane: pl2)
    _ = grid.savePlane(plane: pl3)
    
    _ = grid.computePlanePointsList()
    for _ in 0...2 {
        let ppi = PlanePointIterator(pl: grid.getPlane(pos: 0)!)
        while (ppi.hasNext()) {
            let point = ppi.next()
            #expect(grid.isPointOnPlane(row: point.x, col: point.y).isOnPlane)
        }
    }
}

@Test func computePlanePointListOutsideGrid() async throws {
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    let pl1 = Plane(row: rows / 2, col: 0, orient: Orientation.northSouth)
    let pl2 = Plane(row: 0, col: 6, orient: Orientation.westEast)
    let pl3 = Plane(row: 6, col: 6, orient: Orientation.eastWest)
    _ = grid.savePlane(plane: pl1)
    _ = grid.savePlane(plane: pl2)
    _ = grid.savePlane(plane: pl3)
    
    _ = grid.computePlanePointsList()
    
    #expect(grid.isPlaneOutsideGrid)
}

@Test func computePlanePointListPlanesOverlap() async throws {
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    let pl1 = Plane(row: rows / 2, col: 0, orient: Orientation.northSouth)
    let pl2 = Plane(row: 0, col: 6, orient: Orientation.eastWest)
    let pl3 = Plane(row: 6, col: 6, orient: Orientation.westEast)
    _ = grid.savePlane(plane: pl1)
    _ = grid.savePlane(plane: pl2)
    _ = grid.savePlane(plane: pl3)
        
    #expect(!grid.computePlanePointsList())
}

@Test func generateAnnotation() async throws {
    
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    #expect(grid.generateAnnotation(planeIndex: 0, isHead: false) == 1)
    #expect(grid.generateAnnotation(planeIndex: 0, isHead: true) == 2)
    
}

@Test func getGuessResult() async throws {
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    let pl1 = Plane(row: rows / 2, col: 0, orient: Orientation.northSouth)
    let pl2 = Plane(row: 0, col: 6, orient: Orientation.eastWest)
    let pl3 = Plane(row: 6, col: 6, orient: Orientation.eastWest)
    _ = grid.savePlane(plane: pl1)
    _ = grid.savePlane(plane: pl2)
    _ = grid.savePlane(plane: pl3)
        
    _ = grid.computePlanePointsList()
    
    #expect(grid.getGuessResult(qp: Coordinate2D(x: rows / 2, y: 0)) == GuessType.dead)
    #expect(grid.getGuessResult(qp: Coordinate2D(x: rows / 2, y: 1)) == GuessType.hit)
    #expect(grid.getGuessResult(qp: Coordinate2D(x: rows / 2 + 1, y: 0)) == GuessType.miss)
}

@Test func decodeAnnotation() async throws {
    
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    var result : [Int] = []
    result.append(0);
    #expect(grid.decodeAnnotation(annotation: 1) == result)
    result.removeAll()
    result.append(-1);
    #expect(grid.decodeAnnotation(annotation: 2) == result)
    result.removeAll()
    result.append(0)
    result.append(1);
    #expect(grid.decodeAnnotation(annotation: 5) == result)
    result.removeAll()
    result.append(0)
    result.append(-2)
    #expect(grid.decodeAnnotation(annotation: 9) == result)
    
}

@Test func addGuessPoints() async throws {
    
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    grid.addGuess(gp: GuessPoint(row: 0, col: 0, type: GuessType.hit))
    let guesses = grid.guesses
    #expect(guesses.count == 1)
    #expect(guesses.contains(GuessPoint(row: 0, col: 0, type: GuessType.hit)))
}

@Test func getPlanePoints() async throws {
    let rows = 10
    let cols = 10
    let grid = PlaneGridStubNoPlanes(rowNo: rows, colNo: cols, planeNo: 3, isComputer: false)
    let pl1 = Plane(row: rows / 2, col: 0, orient: Orientation.northSouth)
    let pl2 = Plane(row: 0, col: 6, orient: Orientation.eastWest)
    let pl3 = Plane(row: 6, col: 6, orient: Orientation.eastWest)
    _ = grid.savePlane(plane: pl1)
    _ = grid.savePlane(plane: pl2)
    _ = grid.savePlane(plane: pl3)
        
    let planePointsResult = grid.getPlanePoints(pos: -1)
    #expect(planePointsResult == nil)
    
    let planePointsResult1 = grid.getPlanePoints(pos: 0)
    #expect(planePointsResult1!.count == 9)
}
