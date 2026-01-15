
import '../../../generated/pigeon/battery_api.g.dart';

sealed class BatteryEvent {}

class BatteryStarted extends BatteryEvent {}

class BatteryUpdated extends BatteryEvent {
  final BatteryInfo info;
  BatteryUpdated(this.info);
}