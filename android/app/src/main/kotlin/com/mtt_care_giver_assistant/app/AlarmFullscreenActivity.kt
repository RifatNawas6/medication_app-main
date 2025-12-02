package com.mtt_care_giver_assistant.app

import android.app.Activity
import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import android.widget.Button

class AlarmFullscreenActivity : Activity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // 🔥 Alarm Screen — lock screen এর উপরে show করবে
        window.addFlags(
            WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
            WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON or
            WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
        )

        setContentView(R.layout.activity_alarm_fullscreen)

        // STOP BUTTON
        findViewById<Button>(R.id.stopButton).setOnClickListener {

            val alarmId = intent.getIntExtra("id", -1)

            // 🔥 আজকের alarm cancel
            if (alarmId != -1) {
                AlarmScheduler.cancel(this, alarmId)
            }

            // 🔥 Alarm service STOP
            val stopIntent = Intent(this, AlarmService::class.java).apply {
                action = AlarmService.ACTION_STOP_ALARM
                putExtra("id", alarmId)
            }

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                startForegroundService(stopIntent)
            } else {
                startService(stopIntent)
            }

            finish()
        }
    }
}
