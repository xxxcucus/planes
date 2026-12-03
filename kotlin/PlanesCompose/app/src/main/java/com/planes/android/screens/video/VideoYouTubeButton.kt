package com.planes.android.screens.video

import android.content.Context
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.wrapContentHeight
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.core.os.ConfigurationCompat
import com.planes.android.utils.YouTubeUtils
import java.util.Locale


@Composable
fun VideoYouTubeButton(entry: VideoModel, modifier: Modifier) {

    val context = LocalContext.current
    val containerColor = MaterialTheme.colorScheme.surfaceVariant
    val borderColor = Color.Transparent

    val configuration = LocalConfiguration.current

    val isGerman = remember(configuration) {
        isSystemLanguageGerman(context)
    }

    Card(
        modifier.combinedClickable(
            onClick = {
                if (isGerman)
                    YouTubeUtils.playLinkInYoutube(entry.getYoutubeLinkGerman(), context)
                else
                    YouTubeUtils.playLinkInYoutube(entry.getYoutubeLink(), context)
            }
        ).wrapContentHeight(),
        shape = RectangleShape,
        border = BorderStroke(2.dp, borderColor),
        colors = CardDefaults.cardColors(containerColor = containerColor),
        elevation = CardDefaults.cardElevation(
            defaultElevation = 0.dp
        )
    ) {

        Box(
            modifier = Modifier
                .fillMaxSize()
                .padding(8.dp),
            contentAlignment = Alignment.Center
        ) {
            Text(
                text = entry.getVideoName(),
                style = MaterialTheme.typography.bodyMedium,
                color = MaterialTheme.colorScheme.onSurfaceVariant,
                textAlign = TextAlign.Center
            )
        }
    }
}

fun isSystemLanguageGerman(context: Context): Boolean {
    val locales = ConfigurationCompat.getLocales(context.resources.configuration)
    val primaryLocale = locales.get(0) ?: Locale.getDefault()
    return primaryLocale.language.equals(Locale.GERMAN.language, ignoreCase = true)
}
