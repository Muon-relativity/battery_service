import 'package:battery_service/presentation/battery/bloc/battery_bloc.dart';
import 'package:battery_service/presentation/battery/bloc/battery_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/battery/battery_event_handler.dart';
import 'data/battery/battery_service_impl.dart';
import 'generated/pigeon/battery_api.g.dart';

import 'presentation/battery/pages/battery_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Pigeon HostApi 생성
  final batteryApi = BatteryApi();

  // 파라미터 주입
  final batteryService = BatteryServiceImpl(batteryApi);

  // FlutterApi 이벤트 연결
  BatteryEventApi.setUp(
    BatteryEventHandler(batteryService),
  );

  final bloc = BatteryBloc(batteryService)
    ..add(BatteryStarted());

  runApp(
    BlocProvider.value(
      value: bloc,
      child: const MaterialApp(home: BatteryPage()),
    ),
  );
}
