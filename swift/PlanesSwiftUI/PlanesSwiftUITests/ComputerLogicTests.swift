
import Testing

@Test func mapIndexToPlane() async throws {
    let cl = ComputerLogic(rowNo: 10, colNo:  10, planeno: 3)
    #expect(cl.mapPlaneToIndex(pl: cl.mapIndexToPlane(idx: 50)) == 50)
}

@Test func updateChoiceMapMissingInfo() async throws {
    let pl = Plane(row: 4, col: 5, orient: Orientation.eastWest)
    let cl = ComputerLogic(rowNo: 10, colNo: 10, planeno: 3)
    cl.updateChoiceMapMissInfo(row: 5, col: 5)
    let index = cl.mapPlaneToIndex(pl: pl)
    #expect(cl.choicesArray[index] == -1)
}

@Test func updateChoiceMapHitInfo() async throws {
    let pl = Plane(row: 4, col: 5, orient: Orientation.eastWest)
    let cl = ComputerLogic(rowNo: 10, colNo: 10, planeno: 3)
    let index = cl.mapPlaneToIndex(pl: pl)
    cl.choicesArray[index] = 1
    cl.updateChoiceMapHitInfo(row: 5, col: 5)
    #expect(cl.choicesArray[index] == 2)
}
    
@Test func updateChoiceMapPlaneData() async throws {
    let cl = ComputerLogic(rowNo: 10, colNo: 10, planeno: 3)
    let pl = Plane(row: 4, col: 5, orient: Orientation.eastWest)
    cl.updateChoiceMapPlaneData(pl: pl)

    let grid = PlaneGrid(rowNo: 10, colNo: 10, planeNo: 3, isComputer: false)
    _ = grid.savePlane(plane: pl)
    _ = grid.computePlanePointsList()

    for gp in cl.extendedListGuesses {
        #expect(grid.isPointOnPlane(row: gp.row, col: gp.col).isOnPlane)
    }
}
    
@Test func makeChoiceFindHeadModeMaxExists() async throws {

    let cl = ComputerLogic(rowNo: 10, colNo: 10, planeno: 3)
    let pl = Plane(row: 4,col: 5, orient: Orientation.eastWest)
    let index = cl.mapPlaneToIndex(pl: pl)

    cl.choicesArray[index] = 1
    let result = cl.makeChoiceFindHeadMode()

    #expect(result == Coordinate2D(x: 4, y: 5))
}

@Test func makeChoiceFindHeadModeMaxDoesNotExist() async throws {
    let cl = ComputerLogic(rowNo: 10, colNo: 10, planeno: 3)

    for i in 0...cl.choicesArray.count - 1 {
        cl.choicesArray[i] = -1
    }
    #expect(cl.makeChoiceFindHeadMode() == nil)
}

@Test func  makeChoiceFindPositionModeChoiceDoesNotExist() async throws {
    let cl = ComputerLogic(rowNo: 10, colNo: 10, planeno: 3)
    let hd = HeadData(row: 10, col: 10, headRow: 5, headCol: 5)
    for i in 0...3  {
        hd.options[i].discarded = true
    }
    cl.headDataList.append(hd)

    #expect(cl.makeChoiceFindPositionMode() == nil)
}

@Test func makeChoiceFindPositionModeChoiceDoesExist() async throws {
    let cl = ComputerLogic(rowNo: 10, colNo: 10, planeno: 3)
    let hd = HeadData(row: 10, col: 10, headRow: 5, headCol: 5)
    for i in 0...2 {
        hd.options[i].discarded = true
    }
    cl.headDataList.append(hd)

    let coords = cl.makeChoiceFindPositionMode()!
    let notTested = hd.options[3].pointsNotTested
    let index = notTested.firstIndex(of: coords)
    
    #expect(index != nil)
}

@Test func makeChoiceRandomModeChoiceDoesExist() async throws {
    let cl = ComputerLogic(rowNo: 10, colNo: 10, planeno: 3)
    let result = cl.makeChoiceRandomMode()!

    var found = false

    for i in 0...3 {
        let pl = Plane(row: result.x, col: result.y, orient: Orientation.fromInt(i))
        let index = cl.mapPlaneToIndex(pl: pl)
        if cl.choicesArray[index] == 0 {
            found = true
        }
    }

    #expect(found)
}

@Test func makeChoiceRandomModeChoiceDoesNotExist() async throws {
    let cl = ComputerLogic(rowNo: 10, colNo: 10, planeno: 3)
    for i in 0...cl.choicesArray.count - 1 {
        cl.choicesArray[i] = -1
    }

    #expect(cl.makeChoiceRandomMode() == nil)
}
