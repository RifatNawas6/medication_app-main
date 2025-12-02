package com.mtt_care_giver_assistant.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Intent
import android.media.MediaPlayer
import android.media.RingtoneManager
import android.os.Build
import android.os.IBinder
import androidx.core.app.NotificationCompat
import android.app.PendingIntent
import android.content.Context

class AlarmService : Service() {

    private var mediaPlayer: MediaPlayer? = null
    private val CHANNEL_ID = "alarm_channel_id"

    private var alarmId: Int = -1

    companion object {
        const val ACTION_STOP_ALARM = "STOP_ALARM"
    }

    override fun onCreate() {
        super.onCreate()
        createNotificationChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {

        // 🔥 FIX 1: Correct alarmId extraction
        alarmId = intent?.getLongExtra("alarm_id", -1L)?.toInt() ?: -1

        // 🔥 If pressed STOP action:
        if (intent?.action == ACTION_STOP_ALARM) {
            stopAlarm()
            return START_NOT_STICKY
        }

        // 🔥 FIX 2: Pass alarmId to notification
        val notification = buildNotification(alarmId)
        startForeground(1, notification)

        // 🔥 Open Fullscreen Activity
        val fullIntent = Intent(this, AlarmFullscreenActivity::class.java).apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
            putExtra("alarm_id", alarmId)
        }
        startActivity(fullIntent)

        // 🔥 Play alarm continuously
        playDefaultAlarm()

        return START_STICKY
    }


    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                "Alarm Channel",
                NotificationManager.IMPORTANCE_HIGH
            )
            channel.setSound(null, null)
            val nm = getSystemService(NotificationManager::class.java)
            nm.createNotificationChannel(channel)
        }
    }

    // 🛠 FIXED: alarmId passed from function argument
private fun buildNotification(alarmId: Int): Notification {

    val fullIntent = Intent(this, AlarmFullscreenActivity::class.java).apply {
        addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
        putExtra("alarm_id", alarmId)
    }

    val fullPendingIntent = PendingIntent.getActivity(
        this,
        alarmId,
        fullIntent,
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
    )

    // STOP BUTTON Intent
    val stopIntent = Intent(this, AlarmService::class.java).apply {
        action = ACTION_STOP_ALARM
        putExtra("alarm_id", alarmId)
    }

    val stopPending = PendingIntent.getService(
        this,
        alarmId,
        stopIntent,
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
    )

    return NotificationCompat.Builder(this, CHANNEL_ID)
        .setContentTitle("Alarm")
        .setContentText("Alarm is ringing")
        .setSmallIcon(android.R.drawable.ic_lock_idle_alarm)
        .setPriority(NotificationCompat.PRIORITY_HIGH)
        .setCategory(NotificationCompat.CATEGORY_ALARM)
        .setOngoing(true)
        .setContentIntent(fullPendingIntent)
        .setFullScreenIntent(fullPendingIntent, true) // 🔥 Fullscreen activity
        .addAction(android.R.drawable.ic_media_pause, "Stop", stopPending)
        .build()
}


    private fun playDefaultAlarm() {
        val uri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM)
        mediaPlayer = MediaPlayer.create(this, uri)
        mediaPlayer?.isLooping = true
        mediaPlayer?.start()
    }

    fun stopAlarm() {
        mediaPlayer?.stop()
        mediaPlayer?.release()
        mediaPlayer = null

        stopForeground(true)
        stopSelf()
    }

    override fun onDestroy() {
        mediaPlayer?.stop()
        mediaPlayer?.release()
        mediaPlayer = null
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null
}
