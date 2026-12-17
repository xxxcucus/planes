
internal class PlaneGridStubNoPlanes: PlaneGrid {
    override init(rowNo: Int, colNo: Int, planeNo: Int, isComputer: Bool) {
        super.init(rowNo: rowNo, colNo: colNo, planeNo: planeNo, isComputer: isComputer)
    }

    override func initGrid() {}
}

