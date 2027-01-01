package com.planes.android.screens.singleplayergame

import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.Dp

@Composable
fun BoardSquareBoardEditing(
    index: Int, squareSizeDp: Dp,
    planesGridViewModel: PlaneGridViewModel,
    onClick: (Int) -> Unit
) {
    val row = index / planesGridViewModel.getColNo()
    val col = index % planesGridViewModel.getColNo()

    val pointOnPlane = planesGridViewModel.isPointOnPlane(col, row)

    if (!pointOnPlane.first) {
        GridSquareBoardEditing(squareSizeDp, MaterialTheme.colorScheme.background)
    } else {
        val annotation = planesGridViewModel.getAnnotation(pointOnPlane.second)
        if (annotation != null) {
            val planesIdx = planesGridViewModel.decodeAnnotation(annotation)
            if (planesIdx.size == 1) {
                GridSquareBoardEditing(
                    selectedPlane = planesGridViewModel.getSelectedPlane(),
                    annotation = if (planesIdx[0] < 0) -2 else planesIdx[0] + 1,
                    widthDp = squareSizeDp,
                    backgroundColor = MaterialTheme.colorScheme.background,
                    index = index,
                    onClick = onClick
                )
                //Log.d("Planes", "plane ${planesIdx[0]}")
            } else {
                GridSquareBoardEditing(
                    selectedPlane = planesGridViewModel.getSelectedPlane(),
                    annotation = -1,
                    widthDp = squareSizeDp,
                    backgroundColor = MaterialTheme.colorScheme.background,
                    index = index,
                    onClick = onClick
                )
            }
        } else {
            GridSquareBoardEditing(squareSizeDp, MaterialTheme.colorScheme.background)
        }
    }
}