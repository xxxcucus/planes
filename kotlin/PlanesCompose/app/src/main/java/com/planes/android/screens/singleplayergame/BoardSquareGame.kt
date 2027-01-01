package com.planes.android.screens.singleplayergame

import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.Dp

@Composable
fun BoardSquareGame(
    index: Int, squareSizeDp: Dp, squareSizePx: Float,
    planesGridViewModel: PlaneGridViewModel,
    onClick: (Int) -> Unit
) {
    val row = index / planesGridViewModel.getColNo()
    val col = index % planesGridViewModel.getColNo()

    val pointOnPlane = planesGridViewModel.isPointOnPlane(col, row)

    val guess = planesGridViewModel.getGuessAtPosition(col, row)

   if (!pointOnPlane.first) {
       GridSquareGame(
           isComputer = planesGridViewModel.isComputer(),
           annotation = 0,
           guess = guess,
           widthDp = squareSizeDp,
           backgroundColor = MaterialTheme.colorScheme.background,
           index = index,
           onClick = onClick
       )
   } else {
       val annotation = planesGridViewModel.getAnnotation(pointOnPlane.second)

       if (annotation != null) {
           val planesIdx = planesGridViewModel.decodeAnnotation(annotation)

           if (planesIdx.size == 1) {
               GridSquareGame(
                   isComputer = planesGridViewModel.isComputer(),
                   annotation = if (planesIdx[0] < 0) -2 else planesIdx[0] + 1,
                   guess = guess,
                   widthDp = squareSizeDp,
                   backgroundColor = MaterialTheme.colorScheme.background,
                   index = index,
                   onClick = onClick
               )
               //Log.d("Planes", "plane ${planesIdx[0]}")
           } else {
               GridSquareGame(
                   isComputer = planesGridViewModel.isComputer(),
                   annotation = -1,
                   guess = guess,
                   widthDp = squareSizeDp,
                   backgroundColor = MaterialTheme.colorScheme.background,
                   index = index,
                   onClick = onClick
               )
           }
       } else {
           GridSquareGame(
               isComputer = planesGridViewModel.isComputer(),
               annotation = 0,
               guess = guess,
               widthDp = squareSizeDp,
               backgroundColor = MaterialTheme.colorScheme.background,
               index = index,
               onClick = onClick
           )
       }
   }

}