import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/notification_service.dart';

class AppSettingsProvider extends ChangeNotifier {
  final SharedPreferences _prefs;

  bool _hydrationReminderEnabled = true;
  bool _exerciseReminderEnabled = true;
  bool _voiceFeedbackEnabled = false;

  AppSettingsProvider(this._prefs) {
    _loadSettings();
  }

  bool get hydrationReminderEnabled => _hydrationReminderEnabled;
  bool get exerciseReminderEnabled => _exerciseReminderEnabled;
  bool get voiceFeedbackEnabled => _voiceFeedbackEnabled;

  Future<void> _loadSettings() async {
    _hydrationReminderEnabled = _prefs.getBool('hydration_reminder') ?? true;
    _exerciseReminderEnabled = _prefs.getBool('exercise_reminder') ?? false;
    _voiceFeedbackEnabled = _prefs.getBool('voice_feedback') ?? false;
    notifyListeners();

    if (_hydrationReminderEnabled || _exerciseReminderEnabled) {
      await NotificationService.instance.init();
    }
  }

  Future<void> toggleHydrationReminder(bool value) async {
    _hydrationReminderEnabled = value;
    await _prefs.setBool('hydration_reminder', value);
    notifyListeners();
    if (value) {
      await NotificationService.instance.showNotification(
        title: 'Rappel hydratation activé',
        body: 'Je vous rappelerai de boire de l\'eau régulièrement.',
      );
    }
  }

  Future<void> toggleExerciseReminder(bool value) async {
    _exerciseReminderEnabled = value;
    await _prefs.setBool('exercise_reminder', value);
    notifyListeners();
    if (value) {
      await NotificationService.instance.showNotification(
        title: 'Rappel exercices activé',
        body: 'Je vous proposerai des rappels pour bouger.',
      );
    }
  }

  Future<void> toggleVoiceFeedback(bool value) async {
    _voiceFeedbackEnabled = value;
    await _prefs.setBool('voice_feedback', value);
    notifyListeners();
  }
}
