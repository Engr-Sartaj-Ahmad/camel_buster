import 'dart:ui';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import '../../core/utils/debug_print.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: androidSettings, iOS: iosSettings),
    );
    DebugPrint.log('Notifications initialized', tag: 'NOTIF');
  }

  Future<void> showGoalNotification({
    required String matchTitle,
    required String scorer,
    required int minute,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'goals_channel',
      'Goal Alerts',
      channelDescription: 'Notifications for match goals',
      importance: Importance.high,
      priority: Priority.high,
      color: Color(0xFF1DB954),
    );
    const iosDetails = DarwinNotificationDetails();

    await _plugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      '⚽ GOAL!',
      '$scorer scored in $matchTitle (${minute})',
      const NotificationDetails(android: androidDetails, iOS: iosDetails),
    );
    DebugPrint.log('Goal notification: $scorer', tag: 'NOTIF');
  }

  Future<void> showMatchStartNotification({
    required String matchTitle,
    required DateTime kickoff,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'kickoff_channel',
      'Kickoff Reminders',
      channelDescription: 'Match starting soon',
      importance: Importance.high,
    );

    await _plugin.zonedSchedule(
      matchTitle.hashCode,
      'Match Starting Soon',
      '$matchTitle kicks off in 15 minutes',
      tz.TZDateTime.from(kickoff.subtract(const Duration(minutes: 15)), tz.local),
      const NotificationDetails(android: androidDetails, iOS: DarwinNotificationDetails()),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
    DebugPrint.log('Match reminder scheduled: $matchTitle', tag: 'NOTIF');
  }
}
