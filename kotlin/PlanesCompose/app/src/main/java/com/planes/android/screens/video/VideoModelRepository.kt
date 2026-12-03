package com.planes.android.screens.video

import android.content.Context
import androidx.core.content.ContextCompat.getString
import com.planes.android.R

class VideoModelRepository : VideoModelRepositoryInterface {

    var m_PlayList = mutableListOf<VideoModel>()

    override fun create(context: Context) {

        val guessingVideoModel = VideoModel(
            getString(context, R.string.guessingplanestutorial),
            getString(context, R.string.video_guessing_description),
            "https://youtu.be/CAxSPp2h_Vo",
            "https://youtu.be/vAcUF4v5Ub4")
        val positioningVideoModel = VideoModel(
            getString(context, R.string.positioningplanestutorial),
            getString(context, R.string.video_positioning_description),
            "https://youtu.be/qgL0RdwqBRY",
            "https://youtu.be/e26gxqhjt6Q"
            )
        val singlePlayerVideoModel = VideoModel(
            getString(context, R.string.singleplayertutorial),
            getString(context, R.string.video_singleplayer_description),
            "https://youtu.be/N2Cg8eflCxM",
            "https://youtube.com/shorts/MibHWSEeKPs")
        val multiPlayerVideoModel = VideoModel(
            getString(context, R.string.multiplayertutorial),
            getString(context, R.string.video_multiplayer_description),
            "https://youtu.be/mlSvZREBTwA",
            "https://youtu.be/T23j9kecZgo")

        m_PlayList = mutableListOf(guessingVideoModel, positioningVideoModel, singlePlayerVideoModel, multiPlayerVideoModel)
    }

    override fun getPlayList(): List<VideoModel> {
        return m_PlayList.toList()
    }


}