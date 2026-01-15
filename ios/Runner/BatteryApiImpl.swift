//
//  BatteryApiImpl.swift
//  Runner
//
//  Created by Haejun Lee on 1/5/26.
//
import Foundation
import UIKit

class BatteryApiImpl: NSObject, BatteryApi {
    override init() {
        super.init()
        UIDevice.current.isBatteryMonitoringEnabled = true
    }
    
    func getBatteryInfo() throws -> BatteryInfo {
      let device = UIDevice.current

      let level = device.batteryLevel
      let state = device.batteryState

      let batteryLevel: Int64
      if level < 0 {
        batteryLevel = 0
      } else {
        batteryLevel = Int64(level * 100)
      }

      let isCharging = (state == .charging || state == .full)

      return BatteryInfo(
        level: batteryLevel,
        isCharging: isCharging
      )
    }
}
