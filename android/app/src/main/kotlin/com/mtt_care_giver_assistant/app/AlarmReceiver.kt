package com.mtt_care_giver_assistant.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log
import androidx.core.content.ContextCompat
import java.util.Calendar

class AlarmReceiver : BroadcastReceiver() {

    override fun onReceive(context: Context, intent: Intent?) {

        Log.d("AlarmDBG", "AlarmReceiver.onReceive called — extras=${intent?.extras}")

        if (intent == null) return

        val alarmId = intent.getLongExtra("alarm_id", -1L)
        val hour = intent.getIntExtra("hour", -1)
        val minute = intent.getIntExtra("minute", -1)

        Log.d("AlarmDBG", "Alarm triggered → id=$alarmId time=$hour:$minute")

        // ------------------------------
        // 1) Start the foreground AlarmService
        // ------------------------------
        val serviceIntent = Intent(context, AlarmService::class.java).apply {
            putExtra("alarm_id", alarmId)
            putExtra("hour", hour)
            putExtra("minute", minute)
        }

        ContextCompat.startForegroundService(context, serviceIntent)

        // ------------------------------
        // 2) Schedule Next-Day Same-Time Alarm
        // ------------------------------
        scheduleNextDayAlarm(context, alarmId, hour, minute)
    }


    private fun scheduleNextDayAlarm(context: Context, id: Long, hour: Int, minute: Int) {

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager

        val nextIntent = Intent(context, AlarmReceiver::class.java).apply {
            putExtra("alarm_id", id)
            putExtra("hour", hour)
            putExtra("minute", minute)
        }

        val pendingIntent = PendingIntent.getBroadcast(
            context,
            id.toInt(),
            nextIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        // next day
        val calendar = Calendar.getInstance().apply {
            add(Calendar.DAY_OF_YEAR, 1)
            set(Calendar.HOUR_OF_DAY, hour)
            set(Calendar.MINUTE, minute)
            set(Calendar.SECOND, 0)
        }

        alarmManager.setExactAndAllowWhileIdle(
            AlarmManager.RTC_WAKEUP,
            calendar.timeInMillis,
            pendingIntent
        )

        Log.d("AlarmDBG", "Next-day alarm scheduled for $hour:$minute")
    }
}
