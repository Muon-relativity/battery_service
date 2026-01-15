


import '../../generated/pigeon/battery_api.g.dart';
import 'battery_service_impl.dart';

class BatteryEventHandler implements BatteryEventApi {

  final BatteryServiceImpl _service;

  BatteryEventHandler(this._service);

  @override
  void onBatteryChanged(BatteryInfo info) {
    _service.emit(info);
  }
}