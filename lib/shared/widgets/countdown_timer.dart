import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/date_formatter.dart';

class CountdownTimer extends StatefulWidget {
  final DateTime targetDate;
  final VoidCallback? onComplete;

  const CountdownTimer({
    super.key,
    required this.targetDate,
    this.onComplete,
  });

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  late Timer _timer;
  String _timeLeft = '';

  @override
  void initState() {
    super.initState();
    _updateTimer();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateTimer());
  }

  void _updateTimer() {
    final diff = widget.targetDate.difference(DateTime.now());
    if (diff.isNegative) {
      _timer.cancel();
      setState(() => _timeLeft = 'LIVE');
      widget.onComplete?.call();
      return;
    }

    setState(() => _timeLeft = DateFormatter.formatCountdown(widget.targetDate));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: _timeLeft == 'LIVE'
            ? AppColors.live.withOpacity(0.15)
            : AppColors.fifaGold.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        _timeLeft,
        style: TextStyle(
          color: _timeLeft == 'LIVE' ? AppColors.live : AppColors.fifaGold,
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}
