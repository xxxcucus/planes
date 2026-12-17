
class PlaneRound {
   
    //size of the grid and number of planes
    var rowNo: Int
    var colNo: Int
    var planeNo: Int

   //whether the computer or the player moves first
   private var isComputerFirst = false

   //the  game statistics
   var gameStats: GameStatistics = GameStatistics()

   //the player and computer's grid
   var playerGrid: PlaneGrid
   var computerGrid: PlaneGrid

   //the list of guesses for computer and player
   var computerGuessList: [GuessPoint] = []
   var playerGuessList: [GuessPoint] = []
    var showPlaneAfterKillGuessList: [GuessPoint] = []

   //the computer's strategy
   var computerLogic: ComputerLogic
   private var state = GameStages.gameNotStarted
   private var roundEndState = RoundEndStatus.cancelled

   
   var roundOptions: PlaneRoundOptions = PlaneRoundOptions()

   private var guessResult = GuessType.miss
   private var playerGuessReaction = PlayerGuessReaction()

    
    init(rowNo: Int, colNo: Int, planeNo: Int) {
        self.rowNo = rowNo
        self.colNo = colNo
        self.planeNo = planeNo

        //builds the plane grid objects
        playerGrid = PlaneGrid(rowNo: rowNo, colNo: colNo, planeNo: planeNo, isComputer: false)
        computerGrid = PlaneGrid(rowNo: rowNo, colNo: colNo, planeNo: planeNo, isComputer: true)

        //builds the computer logic object
        computerLogic = ComputerLogic(rowNo: rowNo, colNo: colNo, planeno: planeNo)

        reset()
        initRound()
    }

    
    private func reset() {
        playerGrid.resetGrid()
        computerGrid.resetGrid()
        playerGuessList.removeAll()
        computerGuessList.removeAll()
        gameStats.reset()
        computerLogic.reset()
    }
    
    func initRound() {
        playerGrid.initGrid()
        computerGrid.initGrid()
        state = GameStages.boardEditing
        isComputerFirst = !isComputerFirst
        playerGuessList.removeAll()
        computerGuessList.removeAll()
        gameStats.reset()
        computerLogic.reset()
        playerGuessReaction.gameStats.reset()
        roundEndState = RoundEndStatus.cancelled
    }
}
