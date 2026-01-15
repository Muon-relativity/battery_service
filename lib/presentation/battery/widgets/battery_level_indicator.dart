import 'dart:async';

import 'package:flutter/material.dart';

class BatteryLevelIndicator extends StatefulWidget {
  final double level; // 0.0 ~ 1.0
  final double size;
  final int barCount;
  final bool isCharging;

  const BatteryLevelIndicator({
    super.key,
    required this.level,
    this.size = 60,
    this.barCount = 5,
    this.isCharging = false,
  });

  @override
  State<BatteryLevelIndicator> createState() =>
      _BatteryLevelIndicatorState();
}

class _BatteryLevelIndicatorState extends State<BatteryLevelIndicator> {
  Timer? _chargingTimer;
  int _animatedBars = 0;

  int get _maxBars =>
      (widget.level.clamp(0, 1) * widget.barCount)
          .ceil()
          .clamp(0, widget.barCount);

  @override
  void initState() {
    super.initState();

    if (widget.isCharging) {
      _startChargingAnimation();
    }
  }

  @override
  void didUpdateWidget(covariant BatteryLevelIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isCharging && !oldWidget.isCharging) {
      _startChargingAnimation();
    }

    if (!widget.isCharging && oldWidget.isCharging) {
      _stopChargingAnimation();
    }
  }

  void _startChargingAnimation() {
    _chargingTimer?.cancel();
    _animatedBars = 0;

    _chargingTimer = Timer.periodic(
      const Duration(milliseconds: 600), // ← 속도 조절 여기
          (_) {
        setState(() {
          _animatedBars++;
          if (_animatedBars > _maxBars) {
            _animatedBars = 0;
          }
        });
      },
    );
  }

  void _stopChargingAnimation() {
    _chargingTimer?.cancel();
    setState(() {
      _animatedBars = _maxBars;
    });
  }

  @override
  void dispose() {
    _chargingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double bodyWidth = widget.size;
    final double bodyHeight = widget.size * 0.6;
    final double padding = bodyWidth * 0.06;

    final double barWidth =
        (bodyWidth - padding * 2) / widget.barCount - 2;
    final double barHeight = bodyHeight * 0.55;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        _BatteryOutline(size: widget.size),

        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: padding),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(widget.barCount, (index) {
                  final filledBars = widget.isCharging
                      ? _animatedBars
                      : _maxBars;

                  return _BatteryBar(
                    filled: index < filledBars,
                    width: barWidth,
                    height: barHeight,
                  );
                }),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BatteryOutline extends StatelessWidget {
  final double size;

  const _BatteryOutline({required this.size});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size * 0.6,
          decoration: BoxDecoration(
            border: Border.all(width: 2, color: Colors.black),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        Positioned(
          right: -size * 0.08,
          top: size * 0.18,
          child: Container(
            width: size * 0.08,
            height: size * 0.25,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ],
    );
  }
}

class _BatteryBar extends StatelessWidget {
  final bool filled;
  final double width;
  final double height;

  const _BatteryBar({
    required this.filled,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 1),
      decoration: BoxDecoration(
        color: filled ? Colors.green : Colors.transparent,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
