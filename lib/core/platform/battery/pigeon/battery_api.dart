import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/generated/pigeon/battery_api.g.dart',
    kotlinOut:
    'android/app/src/main/java/com/example/battery_service/BatteryApi.kt',
    swiftOut:
    'ios/Runner/BatteryApi.swift',
    dartPackageName: 'battery_service',
  ),
)
class BatteryInfo {
  final int level; // 0 ~ 100
  final bool isCharging;

  BatteryInfo({
    required this.level,
    required this.isCharging,
  });
}

@HostApi()
abstract class BatteryApi {
  BatteryInfo getBatteryInfo();
}

@FlutterApi()
abstract class BatteryEventApi {
  void onBatteryChanged(BatteryInfo info);
}