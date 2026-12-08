

//The computer is trying to guess where the player's planes are
//For every position on the table and each of the 4 plane orientations
//it keeps a PlaneOrientationData structure that
//contains all the knowledge that the computer has
//about the corresponding plane
//For each computer guess there can be 3 results
//Miss - the guess is not on a plane
//Hit - the guess is on a plane but it is not on the plane's head
//Dead - the guess is the plane's head


class ComputerLogic {
    // gets the number of rows / defines the grid size
    private var rowNo: Int
    // get the number of cols
    private var colNo: Int

    // maximum number of choices
    private var maxChoiceNo: Int

    // gets the number of planes / number of planes that need to be guessed
    private var planeNo: Int

    // list of already guessed planes
    private var guessedPlaneList: [Plane]

    // list of available data for each head in m_guessHeadList
    var headDataList: [HeadData]

    // gets the list of guesses / list of guesses made until this moment
    private var listGuesses: [GuessPoint]

    // list of extended guesses; when the position of a plane is decided
    // all the points on this plane are considered as misses
    var extendedListGuesses: [GuessPoint]

    // gets the choices / the list of choices
    // choice -2 means that a guess has already been made
    // choice is -1 means that plane position is there impossible
    // choice 0 means no data about the choice is available
    // choice = k means that k data exist that support this choice
    var choicesArray: [Int]

    // array keeping the number of points with positive m_choice influenced by a given point
    // contains:
    // -1 when a guess has been made at this point, the position is impossible, or there is already data about this point
    // a positive number showing how many points are influenced by this point
    private var zero_choices: [Int]

    // put here so that we calculate the list of indices only once
    // this iterator gives all the planes that intersect the
    // point (0,0) on the grid
    private var pipi: PlaneIntersectingPointIterator

    init(rowNo: Int, colNo: Int, planeno: Int) {
        self.rowNo = rowNo
        self.colNo = colNo
        self.maxChoiceNo = rowNo * colNo * 4
        self.planeNo = planeno

        self.choicesArray = Array(repeating: -1, count: maxChoiceNo)
        self.zero_choices = Array(repeating: -1, count: maxChoiceNo / 4)

        self.guessedPlaneList = []
        self.headDataList = []
        self.listGuesses = []
        self.extendedListGuesses = []
        self.pipi = PlaneIntersectingPointIterator(point: Coordinate2D(x: 0, y: 0))

        // initializes the table of choices and the head data
        reset()
        // initializes the iterator that generates all the planes that pass through (0,0)
        pipi.reset()
    }
    
    func reset() {
        // initializes -1 for impossible choice (invalid plane position)
        // with 0 for possible choice
        for i in 0..<maxChoiceNo {
            let pl = mapIndexToPlane(idx: i)
            choicesArray[i] = pl.isPositionValid(row: rowNo, col: colNo) ? 0 : -1
        }

        // clears various lists in the ComputerLogic object
        guessedPlaneList.removeAll()
        // m_guessedHeadList.removeAll()
        listGuesses.removeAll()
        extendedListGuesses.removeAll()
        headDataList.removeAll()
    }
    
    //returns the plane choice with the highest score and true
    //or false if there are no more valid choices
    func makeChoice(computerSkillLevel: Int) -> (Bool, Coordinate2D) {
        //based on the 3 strategies of choice chooses 3 possible moves

        let test1 = makeChoiceFindHeadMode()
        let test2 = makeChoiceFindPositionMode()
        let test3 = makeChoiceRandomMode()

        let skill = (0...2).contains(computerSkillLevel) ? computerSkillLevel : 0
        
        let thresholds = [[2, 4], [4, 6], [6, 8]]

        
        //if there are no more choices to be tested return false
        if !test1.0 {
            return test1
        }

        //generates a random number smaller than 10
        let idx = Int.random(in: 0..<10)
        
        //various random strategies for making a choice
        if test2.0 && test3.0 {
            if (idx < thresholds[skill][0]) {
                return (true, test1.1)
            }
            if idx < thresholds[skill][1] {
                return (true, test2.1)
            } else {
                return (true, test3.1)
            }
        }
        if !test2.0 && test3.0 {
            if (idx < thresholds[skill][0]) {
                return (true, test1.1)
            } else {
                return (true, test3.1)
            }
        }
        if test2.0 && !test3.0 {
            if (idx < thresholds[skill][0]) {
                return (true, test1.1)
            } else {
                return (true, test2.1)
            }
        }
        
        if !test2.0 && !test3.0 {
            return (true, test1.1)
        } else {
            return (false, test1.1)
        }
         
    }

    //make choice in find head mode
    func makeChoiceFindHeadMode() -> (Bool, Coordinate2D) {
        var maxPos: [Int] = []

        //computes the point on the m_choices table
        //which has the highest value
        var maxidx = 0
        
        for i in 1..<maxChoiceNo {
            if choicesArray[i] == choicesArray[maxidx] { maxPos.append(i)
            }
            if choicesArray[i] > choicesArray[maxidx] {
                maxidx = i
                maxPos.removeAll()
                maxPos.append(i)
            }
        }

        //if all the choices are impossible returns false
        if choicesArray[maxidx] == -1 {
            return (false, Coordinate2D(x: 0, y: 0))
        }

        //chooses randomly a point with the maximum probability
        let idx = Int.random(in: 0..<maxPos.count)

        //converts the choice into a plane's head position
        return (true, mapIndexToQPoint(idx: maxPos[idx]))
    }

    //make choice in find plane position mode
    func makeChoiceFindPositionMode() -> (Bool, Coordinate2D) {
        //chose randomly a head data from the list
        //and choose randomly an orientation which is not discarded
        //select a point which was not selected from this orientation

        //if there are no head data structures return false
        if (headDataList.isEmpty) {
            return (false, Coordinate2D(x: 0, y: 0))
        }

        //chooses a random plane head from the list of heads
        var idx = Int.random(in: 0..<headDataList.count)
        
        let hd = headDataList[idx]

        //find the orientation that has the most not tested points
        //and is not discarded
        var max_not_tested = 0
        var good_orientation = -1
        for i in 0...3 {
            let pod = hd.options[i]
            if (!pod.discarded) {
                if (pod.pointsNotTested.count > max_not_tested) {
                    max_not_tested = pod.pointsNotTested.count
                    good_orientation = i
                }
            }
        }

        //if there is no not discarded position with more than zero points not tested
        //return false
        if good_orientation == -1 {
            return (false, Coordinate2D(x: 0, y: 0))
        }

        //choose randomly a point from the points not tested in the chosen orientation
        idx = Int.random(in: 0..<hd.options[good_orientation].pointsNotTested.count)
        
        return (true, hd.options[good_orientation].pointsNotTested[idx])
    }

    //make a random choice
    func makeChoiceRandomMode() -> (Bool, Coordinate2D) {
        //find a random point which has zero score in the choice map
        let idx = Int.random(in: 0..<maxChoiceNo)
        
        //starting from the point next to the point selected
        var count = (idx + 1) % maxChoiceNo

        //if it corresponds to a point with a choice of 0
        //choose this point
        while (count != idx) {
            if choicesArray[count] == 0 {
                return (true, idx: mapIndexToQPoint(idx: count))
            }
            //if the point does not correspond to a zero choice
            //move to the next point
            count = (count + 1) % maxChoiceNo
        }
        //loop until all the points in the m_choices table have been tested
        return (false, Coordinate2D(x: 0, y: 0))
    }
    
    //computes the position in the m_choices array of a given plane
    func mapPlaneToIndex(pl: Plane) -> Int {
        return (pl.col * rowNo + pl.row) * 4 + pl.orient.rawValue
    }

    //computes the plane corresponding to a given position in the choices array
    func mapIndexToPlane(idx: Int) -> Plane {
        let o = Orientation.allCases[idx % 4]
        let temp = idx / 4
        let row = temp % rowNo
        let col = temp / rowNo
        return Plane(row: row, col: col, orient: o)
    }

    //computes the Coordinate2D corresponding to the head of the plane corresponding to the idx
    func mapIndexToQPoint(idx: Int) -> Coordinate2D {
        let temp = idx / 4
        let row = temp % rowNo
        let col = temp / rowNo
        return Coordinate2D(x: row, y: col)
    }
    
    //new info is added the choices are updated
    func addData(gp: GuessPoint) {
        //add to list of guesses
        listGuesses.append(gp)
        extendedListGuesses.append(gp)

        //updates the info in the array of choices
        updateChoiceMap(gp: gp)

        //updates the head data
        updateHeadData(gp: gp)

        
        //checks all head data to see if any plane positions were confirmed
        for idx in headDataList.indices.reversed() {
            //if we decided upon an orientation
            //update the choice map
            //and delete the head data structure
            //append to the list of found planes
        
            let hd = headDataList[idx]
            
            if (hd.correctOrient != -1) {
                let pl = Plane(row: hd.headRow, col: hd.headCol, orient: Orientation.allCases[hd.correctOrient])
                updateChoiceMapPlaneData(pl: pl)
                guessedPlaneList.append(pl)
                headDataList.remove(at: idx)
            }
        }
    }
    
    //update the map of choices
    func updateChoiceMap(gp: GuessPoint) {
        //marks all the 4 positions in the choice map as guessed -2
        for i in 0...3 {
            let plane = Plane(row: gp.row, col: gp.col, orient: Orientation.allCases[i])
            let idx = mapPlaneToIndex(pl: plane)
            choicesArray[idx] = -2
        }
        if gp.type == GuessType.dead {
            updateChoiceMapDeadInfo(row: gp.row, col: gp.col)
        }
        if gp.type == GuessType.hit {
            updateChoiceMapHitInfo(row: gp.row, col: gp.col)
        }
        if gp.type == GuessType.miss {
            updateChoiceMapMissInfo(row: gp.row, col: gp.col)
        }
    }
    
    //updates the choices with info about a dead guess
    func updateChoiceMapDeadInfo(row: Int, col: Int) {
        //do nothing as everything is done in the updateHeadData function
        //the decision to chose a plane is made in the
        //updateHeadData function
        updateChoiceMapMissInfo(row: row, col: col)
    }

    //updates the choices with info about a hit guess
    func updateChoiceMapHitInfo(row: Int, col: Int) {
        //for all the plane positions that are valid and that contain the
        //current position increment their score
        pipi.reset()
        while (pipi.hasNext()) {
            //obtain index for position that includes Coordinate2D(row,col)
            var pl = pipi.next()
            let qp = Coordinate2D(x: row, y: col)
            //add current position to the index to obtain a plane option
            pl = pl.adding(qp: qp)

            //if choice is not valid continue to the next position
            if !pl.isPositionValid(row: rowNo, col: colNo) {
                continue
            }

            //position is valid; check first that it has not
            //being marked as invalid and that increase its score
            let idx = mapPlaneToIndex(pl: pl)
            if choicesArray[idx] >= 0 {
                choicesArray[idx] = choicesArray[idx] + 1
            }
        }
    }

    //updates the choices with info about a miss guess
    func updateChoiceMapMissInfo(row: Int, col: Int) {
        //discard all plane positions that contain this point
        pipi.reset()
        while (pipi.hasNext()) {
            //obtain index for position that includes Coordinate(row,col)
            var pl = pipi.next()
            let qp = Coordinate2D(x: row, y: col)
            //add current position to the index to obtain a plane option
            pl = pl.adding(qp: qp)

            //if choice is not valid continue to the next position
            if !pl.isPositionValid(row: rowNo, col: colNo) {
                continue
            }

            //position is valid; because it includes a miss
            //it must be taken out from the list of choice
            let idx = mapPlaneToIndex(pl: pl)
            if choicesArray[idx] >= 0 {
                choicesArray[idx] = -1
            }
        }
    }

    
    //updates the head data
    func updateHeadData(gp: GuessPoint) {
        //build a list iterator that allows the modification of data
        //updates the head data with the found guess point
        for index in headDataList.indices {
            _ = headDataList[index].update(gp: gp)
        }
        //if the guess point is a head  add a new head data
        //which contains all the knowledge gathered until now
        if (gp.isDead) {
            //create a new head data structure
            let hd = HeadData(row: rowNo, col: colNo, headRow: gp.row, headCol: gp.col)

            //update the head data with all the history of guesses
            for i in extendedListGuesses.indices {
                _ = hd.update(gp: extendedListGuesses[i])
            }

            //append the head data in the list of heads
            headDataList.append(hd)
        }
    }
    
    //updates the choices with the info about a found plane
    func updateChoiceMapPlaneData(pl: Plane) {
        //interprets a plane as a list of miss guesses
        //updates the choice map with this list of guesses
        //and appends the guesses to the list of guesses
        let ppi = PlanePointIterator(pl: pl)

        //not to treat the head of the plane
        _ = ppi.next()
        while (ppi.hasNext()) {
            let qp = ppi.next()
            let gp = GuessPoint(row: qp.x, col: qp.y, type: GuessType.miss)
            updateChoiceMap(gp: gp)
            if !extendedListGuesses.contains(gp) {
                extendedListGuesses.append(gp)
            }
        }
    }
}
