import '../../generated/pigeon/battery_api.g.dart';

abstract class BatteryService {
  Future<BatteryInfo> getBatteryInfo();
  Stream<BatteryInfo> watchBatteryInfo();
  void dispose();
}