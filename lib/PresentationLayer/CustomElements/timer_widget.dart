// this code is AI generated
import 'dart:async';
import 'package:flutter/material.dart';
import '../../LogicLayer/timer.dart';

class TimerWidget extends StatefulWidget {
  const TimerWidget({super.key});

  @override
  State<TimerWidget> createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget> {
  final CustomTimer timer = CustomTimer();

  Timer? updateTimer;

  @override
  void initState() {
    super.initState();
    timer.start();
    // Refresh the UI every second
    updateTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    updateTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(timer.formattedTime, style: const TextStyle(fontSize: 32)),
      ],
    );
  }
}
