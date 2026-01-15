package com.example.battery_service

import BatteryEventApi
import BatteryInfo
import android.content.*
import android.os.BatteryManager
import android.os.SystemClock
import android.util.Log

class BatteryEventSender(
    private val context: Context,
    private val eventApi: BatteryEventApi
) {
    private var lastLevel: Int = -1
    private var lastCharging: Boolean = false
    private var lastSentTime: Long = 0

    private val minIntervalMs = 800L

    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            if (intent == null) return

            Log.d("##### BatteryEventSender", "Battery status changed " +
                    "broadcast received")

            val level = intent.getIntExtra(BatteryManager.EXTRA_LEVEL, -1)
            val scale = intent.getIntExtra(BatteryManager.EXTRA_SCALE, 100)
            val percent = (level * 100) / scale

            val status = intent.getIntExtra(
                BatteryManager.EXTRA_STATUS,
                BatteryManager.BATTERY_STATUS_UNKNOWN
            )

            Log.d("##### BatteryEventSender", "level: $level, scale: $scale, " +
                    "percent: $percent, status: $status")

            val isCharging =
                status == BatteryManager.BATTERY_STATUS_CHARGING ||
                        status == BatteryManager.BATTERY_STATUS_FULL

            val now = SystemClock.elapsedRealtime()

            val changed =
                percent != lastLevel || isCharging != lastCharging

            val timeOk = now - lastSentTime >= minIntervalMs

            if (changed && timeOk) {
                lastLevel = percent
                lastCharging = isCharging
                lastSentTime = now

                eventApi.onBatteryChanged(
                    BatteryInfo(
                        percent.toLong(),
                        isCharging
                    )
                ) { res ->
                    // 결과 처리 (필요시)
                }
            }
        }
    }

    fun start() {
        context.registerReceiver(
            receiver,
            IntentFilter(Intent.ACTION_BATTERY_CHANGED)
        )
    }

    fun stop() {
        context.unregisterReceiver(receiver)
    }
}
