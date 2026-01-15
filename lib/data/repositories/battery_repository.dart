import '../../generated/pigeon/battery_api.g.dart';

class BatteryRepository {
  final BatteryApi _api = BatteryApi();

  Future<BatteryInfo> fetchBatteryInfo() async {
    final platformInfo = await _api.getBatteryInfo();

    return BatteryInfo(
      level: platformInfo.level,
      isCharging: platformInfo.isCharging,
    );
  }
}
