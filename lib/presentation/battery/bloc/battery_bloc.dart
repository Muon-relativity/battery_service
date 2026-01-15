import 'dart:async';

import 'package:battery_service/domain/battery/battery_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../generated/pigeon/battery_api.g.dart';
import 'battery_event.dart';
import 'battery_state.dart';

class BatteryBloc extends Bloc<BatteryEvent, BatteryState> {
  final BatteryService _service;
  StreamSubscription<BatteryInfo>? _sub;

  BatteryBloc(this._service) : super(const BatteryState(level: 0, isCharging: false)) {
    on<BatteryStarted>(_onStarted);
    on<BatteryUpdated>(_onUpdated);
  }

  Future<void> _onStarted(BatteryStarted event, Emitter<BatteryState> emit) async {
    final current = await _service.getBatteryInfo();
    emit(state.copyWith(level: current.level, isCharging: current.isCharging));

    _sub?.cancel();
    _sub = _service.watchBatteryInfo().listen((info) {
      add(BatteryUpdated(info));
    });
  }

  void _onUpdated(BatteryUpdated event, Emitter<BatteryState> emit) {
    emit(state.copyWith(level: event.info.level, isCharging: event.info.isCharging));
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    _service.dispose();
    return super.close();
  }
}
