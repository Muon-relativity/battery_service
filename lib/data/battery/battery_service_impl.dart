

import 'dart:async';

import 'package:battery_service/domain/battery/battery_service.dart';
import 'package:battery_service/generated/pigeon/battery_api.g.dart';

class BatteryServiceImpl implements BatteryService {
  final BatteryApi hostApi;
  final StreamController<BatteryInfo> _controller =
  StreamController.broadcast();

  BatteryServiceImpl(this.hostApi);

  @override
  void dispose() {
    _controller.close();
  }

  @override
  Future<BatteryInfo> getBatteryInfo() {
    return hostApi.getBatteryInfo();
  }

  @override
  Stream<BatteryInfo> watchBatteryInfo() {
    return _controller.stream;
  }

  void emit(BatteryInfo info) {
    _controller.add(info);
  }
}