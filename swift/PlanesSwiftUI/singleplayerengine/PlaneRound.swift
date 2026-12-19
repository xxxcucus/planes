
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
    
    //switches to the state GameNotStarted
    func setRoundEnd(isComputerWinner: Bool, isDraw: Bool) {
        state = GameStages.gameNotStarted
        roundEndState = if (isDraw) {
            RoundEndStatus.draw
        } else if (isComputerWinner) {
            RoundEndStatus.computerWins
        } else {
            RoundEndStatus.playerWins
        }
    }
    
    func updateStatsWhenRoundEnds(isComputerWinner: Bool, isDraw: Bool) {
        if state != GameStages.game {
            return
        }

        if isDraw {
            gameStats.addDrawResult()
        } else {
            gameStats.updateWins(isComputerWinner: isComputerWinner)
        }
    }
    
    func cancelRound() {
        state = GameStages.gameNotStarted
        roundEndState = RoundEndStatus.cancelled
    }
    
    func doneClicked() {
        state = GameStages.game
    }

    /**
     * @param gp - the player's guess together with its evaluation
     * Plays a step in the game, as triggered by the player's guess gp.
     */
    func playerGuess(gp: GuessPoint) -> PlayerGuessReaction {
        var pgr = PlayerGuessReaction()
        if (state != GameStages.game) {
            return pgr
        }
        if (isComputerFirst) {
            updateGameStatsAndReactionComputer(pgr: &pgr)
            updateGameStatsAndGuessListPlayer(gp: gp)
        } else {
            updateGameStatsAndGuessListPlayer(gp: gp)
            updateGameStatsAndReactionComputer(pgr: &pgr)
        }
        let roundEndsResult = checkIfRoundEnds()
        if (roundEndsResult.playerFinished || roundEndsResult.computerFinished) {
            if (roundEndsResult.playerFinished && roundEndsResult.computerFinished) {
                gameStats.addDrawResult()
                pgr.isDraw = true
            } else {
                pgr.isDraw = false
                gameStats.updateWins(isComputerWinner: roundEndsResult.computerFinished)
            }
            pgr.roundEnds = true
            state = GameStages.gameNotStarted
            pgr.isPlayerWinner = roundEndsResult.playerFinished
        } else {
            pgr.roundEnds = false
        }
        pgr.gameStats = gameStats
        return pgr
    }
    
    /**
     * @param row, col - coordinates of player's guess
     * Plays a step in the game, as triggered by the the player's guess coordinates.
     */
    func playerGuessIncomplete(row: Int, col: Int) -> (guessResult: GuessType, playerGuessReaction: PlayerGuessReaction) {
        let qp = Coordinate2D(x: col, y: row)
        let guessRes = computerGrid.getGuessResult(qp: qp)
        let gp = GuessPoint(row: qp.x, col: qp.y, type: guessRes)
        let pgr = playerGuess(gp: gp)
        return (guessRes, pgr)
    }
    
    func playerGuess(row: Int, col: Int) {
        let result = playerGuessIncomplete(row: row, col: col)
        guessResult = result.guessResult
        playerGuessReaction = result.playerGuessReaction
    }
    
    /**
     * Rotate the plane and return false if the current plane configuration is valid.
     */
    func rotatePlane(idx: Int) -> Bool {
        guard playerGrid.rotatePlane(idx: idx) else { return false }
        return !(playerGrid.doPlanesOverlap || playerGrid.isPlaneOutsideGrid)
    }

    /**
     * Move the plane left and return false if the current plane configuration is valid.
     */
    func movePlaneLeft(idx: Int) -> Bool {
        guard playerGrid.movePlaneLeft(idx: idx) else { return false }
        return !(playerGrid.doPlanesOverlap || playerGrid.isPlaneOutsideGrid)
    }

    /**
     * Move the plane right and return false if the current plane configuration is valid.
     */
    func movePlaneRight(idx: Int) -> Bool {
        guard playerGrid.movePlaneRight(idx: idx) else { return false }
        return !(playerGrid.doPlanesOverlap || playerGrid.isPlaneOutsideGrid)
    }

    /**
     * Move the plane upwards and return false if the current plane configuration is valid.
     */
    func movePlaneUpwards(idx: Int) -> Bool {
        guard playerGrid.movePlaneUpwards(idx: idx) else { return false }
        return !(playerGrid.doPlanesOverlap || playerGrid.isPlaneOutsideGrid)
    }

    /**
     * Move the plane downwards and return false if the current plane configuration is valid.
     */
    func movePlaneDownwards(idx: Int) -> Bool {
        guard playerGrid.movePlaneDownwards(idx: idx) else { return false }
        return !(playerGrid.doPlanesOverlap || playerGrid.isPlaneOutsideGrid)
    }
    
    func getPlaneSquareType(grid: PlaneGrid, row: Int, col: Int) -> Int {
        let isOnPlane = grid.isPointOnPlane(row: row, col: col)
        if !isOnPlane.isOnPlane {
            return 0
        }
        let annotation = grid.getPlanePointAnnotation(idx: isOnPlane.index!)
        let planesIdx = grid.decodeAnnotation(annotation: annotation)
        if planesIdx.count > 1 {
            return -1
        }
        if planesIdx.count == 1 {
            if planesIdx[0] < 0 {
                return -2
            }  else {
                return planesIdx[0] + 1
            }
        }
        return 0
    }
    
    func getPlaneSquareType(row: Int, col: Int, isComputer: Bool) -> Int {
        if (isComputer) {
            return getPlaneSquareType(grid: computerGrid, row: row, col: col)
        } else {
            return getPlaneSquareType(grid: playerGrid, row: row, col: col)
        }
    }
    
    //opponent move in multiplayer game
    func addComputerMove(row: Int, col: Int) {
        //use the player grid to see the result of the grid
        let tp = playerGrid.getGuessResult(qp: Coordinate2D(x: row, y: col))
        let gp = GuessPoint(row: row, col: col, type: tp)

        //update the computer guess list
        computerGuessList.append(gp)
        playerGrid.addGuess(gp: gp)

        updateGameStats(gp: gp, isComputer: true)
    }

    func addPlayerMove(row: Int, col: Int) {
        //use the player grid to see the result of the grid
        let tp = computerGrid.getGuessResult(qp: Coordinate2D(x: col, y: row))
        guessResult = tp
        let gp = GuessPoint(row: col, col: row, type: tp)

        //update the computer guess list
        playerGuessList.append(gp)
        computerGrid.addGuess(gp: gp)

        updateGameStats(gp: gp, isComputer: false)
    }
    
    /**
     * Sets the computer skill. When this is during a game reject the change.
     */
    func setComputerSkill(skill: Int) -> Bool {
        if state == GameStages.game {
            return false
        }
        roundOptions.computerSkillLevel = SkillLevel(rawValue: skill) ?? SkillLevel.easy
      return true
    }
    
    func getComputerSkill() -> Int {
        return roundOptions.computerSkillLevel.rawValue
    }


    func setShowPlaneAfterKill(show: Bool) -> Bool {
        if state == GameStages.game {
            return false
        }
      roundOptions.showPlaneAfterKill = show
      return true
    }

    func getShowPlaneAfterKill() -> Bool {
      return roundOptions.showPlaneAfterKill
    }
    
    func updateGameStatsAndReactionComputer(pgr: inout PlayerGuessReaction) {
        if let gpc = guessComputerMove() {
            playerGrid.addGuess(gp: gpc)
            updateGameStats(gp: gpc, isComputer: true)
            pgr.computerMoveGenerated = true
            pgr.computerGuess = gpc
        }
    }
    
    func updateGameStatsAndGuessListPlayer(gp: GuessPoint) {
        //update the game statistics
        updateGameStats(gp: gp, isComputer: false)
        //add the player's guess to the list of guesses
        // assume that the guess is different from the other guesses
        playerGuessList.append(gp)
        computerGrid.addGuess(gp: gp)
        
        if (gp.isDead && roundOptions.showPlaneAfterKill) {
            if let pos = computerGrid.searchPlane(row: gp.row, col: gp.col) {
                if let planePoints = computerGrid.getPlanePoints(pos: pos) {
                    showPlaneAfterKillGuessList.removeAll()
                    for i in planePoints.indices {
                        let gp1 = GuessPoint(row: planePoints[i].x, col: planePoints[i].y, type: GuessType.hit)
                        if (!playerGuessList.contains(gp1)) {
                            playerGuessList.append(gp1)
                            showPlaneAfterKillGuessList.append(gp1)
                            computerGrid.addGuess(gp: gp1)
                        }
                    }
                }
            }
        }
    }
    
    //based on the available information makes the next move for the computer
    func guessComputerMove() -> GuessPoint? {
        //use the computer strategy to get a move
        if let p = computerLogic.makeChoice(computerSkillLevel: roundOptions.computerSkillLevel.rawValue) {
            //use the player grid to see the result of the grid
            let tp = playerGrid.getGuessResult(qp: p)
            let gp = GuessPoint(row: p.x, col:  p.y, type: tp)
            
            //add the data to the computer strategy
            computerLogic.addData(gp: gp)
            
            //update the computer guess list
            computerGuessList.append(gp)
            return gp
        }
        
        return nil
    }
    
    func updateGameStats(gp: GuessPoint, isComputer: Bool) {
        gameStats.updateStats(gp: gp, isComputer: isComputer)
    }
        
    func checkIfRoundEnds() -> (playerFinished: Bool, computerFinished: Bool) {
        let computerFinished = enoughGuesses(pg: playerGrid, guessList: computerGuessList)
        let playerFinished = enoughGuesses(pg: computerGrid, guessList: playerGuessList)
        return (playerFinished, computerFinished)
    }
        
    func enoughGuesses(pg: PlaneGrid, guessList: [GuessPoint]) -> Bool {
        var count = 0
        for i in guessList.indices {
            let gp = guessList[i]
            if (gp.type == GuessType.dead) {
                count += 1
            }
        }
        return count >= pg.planeNo
    }
    
    func playerGuessAlreadyMade(row: Int, col: Int) -> Bool {
        return playerGuessList.contains { $0.row == row && $0.col == col }
    }

    func computerGuessAlreadyMade(row: Int, col: Int) -> Bool {
        return computerGuessList.contains { $0.row == row && $0.col == col }
    }
    
    func playerHasMoreMoves() -> Bool {
        return playerGuessList.count > computerGuessList.count
    }

    func computerHasMoreMoves() -> Bool {
        return computerGuessList.count > playerGuessList.count
    }

    func playerHasMoreConsideringDeadMoves() -> Bool {
        let validPlayerMoves = playerGuessList.filter { !$0.isDead }.count
        let validComputerMoves = computerGuessList.filter { !$0.isDead }.count
        
        return validComputerMoves < validPlayerMoves
    }

    func computerHasMoreConsideringDeadMoves() -> Bool {
        let validPlayerMoves = playerGuessList.filter { !$0.isDead }.count
        let validComputerMoves = computerGuessList.filter { !$0.isDead }.count
        
        return validComputerMoves > validPlayerMoves
    }
    
}
