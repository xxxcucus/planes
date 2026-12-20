
import Testing

@Test func playerGuessAlreadyMade() async throws {
    let pr = PlaneRound(rowNo: 10, colNo: 10, planeNo: 3)
    #expect(!pr.playerGuessAlreadyMade(row: 0, col: 0))
}

@Test func movesCount() async throws {
    let pr = PlaneRound(rowNo: 10, colNo: 10, planeNo: 3)
    
    pr.computerGuessList = [
        GuessPoint(row: 0, col: 0, type: GuessType.miss),
        GuessPoint(row: 0, col: 1, type: GuessType.miss),
        GuessPoint(row: 0, col: 2, type: GuessType.dead)
    ]
    
    pr.playerGuessList = [
        GuessPoint(row: 0, col: 0, type: GuessType.miss),
        GuessPoint(row: 0, col: 1, type: GuessType.miss),
        GuessPoint(row: 0, col: 2, type: GuessType.dead),
        GuessPoint(row: 0, col: 3, type: GuessType.hit)
    ]
    
    #expect(pr.playerHasMoreConsideringDeadMoves())
    #expect(!pr.computerHasMoreConsideringDeadMoves())
    #expect(pr.playerHasMoreMoves())
    #expect(!pr.computerHasMoreMoves())
}

@Test func guessAlreadyMade() async throws {
    let pr = PlaneRound(rowNo: 10, colNo: 10, planeNo: 3)
    
    pr.computerGuessList = [
        GuessPoint(row: 0, col: 0, type: GuessType.miss),
        GuessPoint(row: 0, col: 1, type: GuessType.miss),
        GuessPoint(row: 0, col: 2, type: GuessType.dead)
    ]
    
    pr.playerGuessList = [
        GuessPoint(row: 0, col: 0, type: GuessType.miss),
        GuessPoint(row: 0, col: 1, type: GuessType.miss),
        GuessPoint(row: 0, col: 2, type: GuessType.dead),
        GuessPoint(row: 0, col: 3, type: GuessType.hit)
    ]
    
    #expect(pr.playerGuessAlreadyMade(row: 0, col: 0))
    #expect(!pr.playerGuessAlreadyMade(row: 1, col: 0))
    #expect(pr.computerGuessAlreadyMade(row: 0, col: 0))
    #expect(!pr.computerGuessAlreadyMade(row: 1, col: 0))
}

@Test func enoughGuesses() async throws {
    let pr = PlaneRound(rowNo: 10, colNo: 10, planeNo: 3)
    
    pr.computerGuessList = [
        GuessPoint(row: 0, col: 0, type: GuessType.miss),
        GuessPoint(row: 0, col: 1, type: GuessType.miss),
        GuessPoint(row: 0, col: 2, type: GuessType.dead)
    ]
    
    pr.playerGuessList = [
        GuessPoint(row: 0, col: 0, type: GuessType.miss),
        GuessPoint(row: 0, col: 1, type: GuessType.miss),
        GuessPoint(row: 0, col: 2, type: GuessType.dead),
        GuessPoint(row: 0, col: 3, type: GuessType.hit)
    ]
    
    var result = pr.checkIfRoundEnds()
    
    #expect(!result.computerFinished)
    #expect(!result.playerFinished)
    
    pr.computerGuessList.append(GuessPoint(row: 1, col: 0, type: GuessType.dead))
    pr.computerGuessList.append(GuessPoint(row: 2, col: 0, type: GuessType.dead))
    
    result = pr.checkIfRoundEnds()
    
    #expect(result.computerFinished)
    #expect(!result.playerFinished)
    
}
