import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/battery_bloc.dart';
import '../bloc/battery_state.dart';
import '../widgets/battery_level_indicator.dart';

class BatteryPage extends StatefulWidget {
  const BatteryPage({super.key});

  @override
  State<BatteryPage> createState() => _BatteryPageState();
}

class _BatteryPageState extends State<BatteryPage> {
  static const int maxBars = 7;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Battery Status'),
        centerTitle: true,
      ),
      body: Center(
        child: BlocBuilder<BatteryBloc, BatteryState>(
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BatteryLevelIndicator(
                  size: 150,
                  barCount: maxBars,
                  level: state.level / 100,
                  isCharging: state.isCharging,
                ),
                const SizedBox(height: 16),
                Text(
                  '${state.level}%',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  state.isCharging ? 'Charging' : 'Not Charging',
                  style: TextStyle(
                    color:
                    state.isCharging ? Colors.green : Colors.grey,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
