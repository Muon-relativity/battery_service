package com.example.battery_service

import BatteryApi
import BatteryInfo
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager

/**
 * Pigeon이 생성한 BatteryApi 인터페이스 구현체
 * ⚠️ 반환 타입, 메서드 시그니처는 생성 코드와 반드시 동일해야 함
 */
class BatteryApiImpl(
    private val context: Context
) : BatteryApi {

    override fun getBatteryInfo(): BatteryInfo {
        val intent = context.registerReceiver(
            null,
            IntentFilter(Intent.ACTION_BATTERY_CHANGED)
        )

        val level = intent?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: 0
        val scale = intent?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: 100
        val status = intent?.getIntExtra(BatteryManager.EXTRA_STATUS, -1) ?: -1

        val percentage = if (level >= 0 && scale > 0) {
            (level * 100) / scale
        } else {
            0
        }

        val isCharging =
            status == BatteryManager.BATTERY_STATUS_CHARGING ||
                    status == BatteryManager.BATTERY_STATUS_FULL

        // 반드시 Pigeon이 생성한 BatteryInfo 타입 반환
        return BatteryInfo(
            percentage.toLong(),
            isCharging
        )
    }
}
