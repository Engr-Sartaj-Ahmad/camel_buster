import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  bool _goalNotificationsEnabled = true;
  bool get goalNotificationsEnabled => _goalNotificationsEnabled;

  bool _matchRemindersEnabled = true;
  bool get matchRemindersEnabled => _matchRemindersEnabled;

  String _preferredQuality = '720p';
  String get preferredQuality => _preferredQuality;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void toggleGoalNotifications() {
    _goalNotificationsEnabled = !_goalNotificationsEnabled;
    notifyListeners();
  }

  void toggleMatchReminders() {
    _matchRemindersEnabled = !_matchRemindersEnabled;
    notifyListeners();
  }

  void setQuality(String quality) {
    _preferredQuality = quality;
    notifyListeners();
  }
}
