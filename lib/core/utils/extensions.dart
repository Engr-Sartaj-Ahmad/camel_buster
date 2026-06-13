import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

extension StringExtension on String {
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String get truncate {
    if (length <= 30) return this;
    return '${substring(0, 27)}...';
  }
}

extension DateTimeExtension on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }
}

extension StatusColor on String {
  Color get matchStatusColor {
    switch (toUpperCase()) {
      case 'LIVE':
      case 'IN PLAY':
      case 'FIRST HALF':
      case 'SECOND HALF':
      case 'HALF TIME':
        return AppColors.live;
      case 'FINISHED':
      case 'FT':
        return AppColors.finished;
      case 'POSTPONED':
      case 'CANCELLED':
        return AppColors.loss;
      default:
        return AppColors.upcoming;
    }
  }
}
