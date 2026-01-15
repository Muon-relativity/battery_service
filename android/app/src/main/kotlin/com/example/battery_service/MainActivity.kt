package com.example.battery_service

import BatteryEventApi
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {

    private lateinit var batteryEventSender: BatteryEventSender

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // 1. Method API 등록 (Flutter → Android)
        BatteryApi.setUp(
            flutterEngine.dartExecutor.binaryMessenger,
            BatteryApiImpl(this)
        )

        // 2. Event API 생성 (Android → Flutter)
        val eventApi = BatteryEventApi(flutterEngine.dartExecutor.binaryMessenger)
        batteryEventSender = BatteryEventSender(this, eventApi)
        batteryEventSender.start()
    }

    override fun onDestroy() {
        super.onDestroy()
        if (::batteryEventSender.isInitialized) {
            batteryEventSender.stop()
        }
    }
}
