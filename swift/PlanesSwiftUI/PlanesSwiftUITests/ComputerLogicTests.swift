
import Testing

@Test func mapIndexToPlane() async throws {
    let cl = ComputerLogic(rowNo: 10, colNo:  10, planeno: 3)
    #expect(cl.mapPlaneToIndex(pl: cl.mapIndexToPlane(idx: 50)) == 50)
}


