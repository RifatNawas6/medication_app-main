package com.mtt_care_giver_assistant.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build

object AlarmScheduler {

    /**
     * Schedules an alarm for a specific hour and minute.
     * AlarmReceiver will reschedule automatically for the next day.
     */
fun schedule(context: Context, id: Int, timestamp: Long) {
    val intent = Intent(context, AlarmReceiver::class.java)
    intent.putExtra("alarm_id", id)

    val pending = PendingIntent.getBroadcast(
        context,
        id,
        intent,
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
    )

    val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager

    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
        // Daily repeat
        alarmManager.setRepeating(
            AlarmManager.RTC_WAKEUP,
            timestamp,
            AlarmManager.INTERVAL_DAY,
            pending
        )
    } else {
        alarmManager.setRepeating(
            AlarmManager.RTC_WAKEUP,
            timestamp,
            AlarmManager.INTERVAL_DAY,
            pending
        )
    }
}


    /**
     * Cancels a daily alarm.
     */
    fun cancel(context: Context, id: Int) {
        val intent = Intent(context, AlarmReceiver::class.java).apply {
            putExtra("alarm_id", id)
        }

        val pending = PendingIntent.getBroadcast(
            context,
            id,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarmManager.cancel(pending)
    }
}
