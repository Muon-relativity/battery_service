class BatteryState {
  final int level;
  final bool isCharging;

  const BatteryState({required this.level, required this.isCharging});

  BatteryState copyWith({int? level, bool? isCharging}) {
    return BatteryState(
      level: level ?? this.level,
      isCharging: isCharging ?? this.isCharging,
    );
  }
}