import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'settings_service.dart';

/// Handles optional daily ATM safety & learning reminders with Android
/// permission requests and safe offline fallback.
class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  static const int _dailySafetyId = 101;
  static const int _learningReminderId = 102;
  static const String _channelId = 'cashora_reminders';
  static const String _channelName = 'Cashora Safety Reminders';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    try {
      tz.initializeTimeZones();
      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );
      const settings = InitializationSettings(android: androidSettings);
      await _plugin.initialize(settings: settings);
      _initialized = true;
    } on MissingPluginException {
      // Safe no-op in widget tests or unsupported platforms.
    } catch (_) {
      // Keep app stable even if platform notifications are unavailable.
    }
  }

  /// Requests Android 13+ notification permission; returns `true` if granted
  /// or if the platform does not require runtime permission.
  Future<bool> requestPermission() async {
    await initialize();
    if (!_initialized) return true;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (android == null) return true;
      final granted = await android.requestNotificationsPermission();
      return granted ?? true;
    } on MissingPluginException {
      return true;
    } catch (_) {
      return true;
    }
  }

  Future<void> syncFromSettings(SettingsService settings) async {
    await initialize();
    if (!settings.notificationsEnabled && !settings.learningRemindersEnabled) {
      await cancelAll();
      return;
    }

    if (settings.notificationsEnabled) {
      await _scheduleDaily(
        id: _dailySafetyId,
        title: 'Cashora ATM Safety Reminder',
        body: 'Shield your PIN, inspect the card slot, and check your surroundings.',
        time: settings.reminderTime,
      );
    } else {
      await _cancelById(_dailySafetyId);
    }

    if (settings.learningRemindersEnabled) {
      final learningTime = TimeOfDay(
        hour: (settings.reminderTime.hour + 1) % 24,
        minute: settings.reminderTime.minute,
      );
      await _scheduleDaily(
        id: _learningReminderId,
        title: 'Cashora Daily Learning',
        body: 'Take 1 minute for today\'s ATM safety challenge or flashcards.',
        time: learningTime,
      );
    } else {
      await _cancelById(_learningReminderId);
    }
  }

  Future<void> showTestNotification() async {
    await initialize();
    try {
      const details = NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription:
              'Optional daily ATM safety and learning reminders',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      );
      await _plugin.show(
        id: 199,
        title: 'Cashora Reminder Active',
        body: 'Your ATM safety reminders are configured.',
        notificationDetails: details,
      );
    } on MissingPluginException {
      // Safe no-op in widget tests.
    } catch (_) {
      // Ignore platform failures gracefully.
    }
  }

  Future<void> _scheduleDaily({
    required int id,
    required String title,
    required String body,
    required TimeOfDay time,
  }) async {
    try {
      final now = tz.TZDateTime.now(tz.local);
      var scheduled = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        time.hour,
        time.minute,
      );
      if (scheduled.isBefore(now)) {
        scheduled = scheduled.add(const Duration(days: 1));
      }

      const details = NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription:
              'Optional daily ATM safety and learning reminders',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      );

      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } on MissingPluginException {
      // Safe no-op in widget tests.
    } catch (_) {
      // Ignore platform failures gracefully.
    }
  }

  Future<void> _cancelById(int id) async {
    try {
      await _plugin.cancel(id: id);
    } on MissingPluginException {
      // Safe no-op in widget tests.
    } catch (_) {}
  }

  Future<void> cancelAll() async {
    try {
      await _plugin.cancelAll();
    } on MissingPluginException {
      // Safe no-op in widget tests.
    } catch (_) {}
  }
}
