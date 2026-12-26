import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists Cashora user preferences locally without storing banking credentials.
class SettingsService extends ChangeNotifier {
  SettingsService._();

  static final SettingsService instance = SettingsService._();

  static const String _displayNameKey = 'user_display_name';
  static const String _notificationsEnabledKey = 'notifications_enabled';
  static const String _learningRemindersEnabledKey = 'learning_reminders_enabled';
  static const String _reminderHourKey = 'reminder_hour';
  static const String _reminderMinuteKey = 'reminder_minute';
  static const String _themeModeKey = 'app_theme_mode';
  static const String _languageCodeKey = 'app_language_code';

  static const String defaultDisplayName = 'Cashora Member';

  String _displayName = defaultDisplayName;
  bool _notificationsEnabled = false;
  bool _learningRemindersEnabled = false;
  int _reminderHour = 19;
  int _reminderMinute = 0;
  ThemeMode _themeMode = ThemeMode.system;
  String _languageCode = 'en';
  bool _loaded = false;

  String get displayName => _displayName;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get learningRemindersEnabled => _learningRemindersEnabled;
  int get reminderHour => _reminderHour;
  int get reminderMinute => _reminderMinute;
  TimeOfDay get reminderTime =>
      TimeOfDay(hour: _reminderHour, minute: _reminderMinute);
  ThemeMode get themeMode => _themeMode;
  String get languageCode => _languageCode;
  bool get isTamil => _languageCode == 'ta';

  Future<void> load({bool force = false}) async {
    if (_loaded && !force) return;
    final prefs = await SharedPreferences.getInstance();
    _displayName = prefs.getString(_displayNameKey) ?? defaultDisplayName;
    _notificationsEnabled = prefs.getBool(_notificationsEnabledKey) ?? false;
    _learningRemindersEnabled =
        prefs.getBool(_learningRemindersEnabledKey) ?? false;
    _reminderHour = prefs.getInt(_reminderHourKey) ?? 19;
    _reminderMinute = prefs.getInt(_reminderMinuteKey) ?? 0;
    _languageCode = prefs.getString(_languageCodeKey) ?? 'en';

    final storedTheme = prefs.getString(_themeModeKey) ?? 'system';
    _themeMode = switch (storedTheme) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };

    _loaded = true;
    notifyListeners();
  }

  Future<void> setDisplayName(String value) async {
    final cleaned = value.trim().isEmpty ? defaultDisplayName : value.trim();
    _displayName = cleaned;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_displayNameKey, cleaned);
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    _notificationsEnabled = enabled;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notificationsEnabledKey, enabled);
  }

  Future<void> setLearningRemindersEnabled(bool enabled) async {
    _learningRemindersEnabled = enabled;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_learningRemindersEnabledKey, enabled);
  }

  Future<void> setReminderTime(TimeOfDay time) async {
    _reminderHour = time.hour;
    _reminderMinute = time.minute;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_reminderHourKey, time.hour);
    await prefs.setInt(_reminderMinuteKey, time.minute);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    final encoded = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await prefs.setString(_themeModeKey, encoded);
  }

  Future<void> setLanguageCode(String code) async {
    _languageCode = code == 'ta' ? 'ta' : 'en';
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageCodeKey, _languageCode);
  }

  @visibleForTesting
  void resetForTesting() {
    _displayName = defaultDisplayName;
    _notificationsEnabled = false;
    _learningRemindersEnabled = false;
    _reminderHour = 19;
    _reminderMinute = 0;
    _themeMode = ThemeMode.system;
    _languageCode = 'en';
    _loaded = false;
    notifyListeners();
  }
}
