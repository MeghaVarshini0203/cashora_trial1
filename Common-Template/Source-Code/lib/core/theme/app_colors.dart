import 'package:material_ui/material_ui.dart';

/// Professional mild blue and white color palette for Cashora (Light & Dark).
class AppColors {
  AppColors._();

  // Light mode — mild blue & crisp white
  static const Color primary = Color(0xFF2B6CB0);
  static const Color primaryLight = Color(0xFF63A4FF);
  static const Color primaryContainer = Color(0xFFE6F0FA);
  static const Color onPrimaryContainer = Color(0xFF143A63);

  static const Color secondary = Color(0xFF4A90C2);
  static const Color secondaryContainer = Color(0xFFEDF5FC);
  static const Color onSecondaryContainer = Color(0xFF1B4566);

  static const Color background = Color(0xFFF7FAFD);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFEEF4FA);
  static const Color border = Color(0xFFD6E4F0);

  static const Color textPrimary = Color(0xFF1A2B3C);
  static const Color textSecondary = Color(0xFF5A6E82);

  // Semantic accents (Light)
  static const Color success = Color(0xFF2E7D6F);
  static const Color successContainer = Color(0xFFE5F4F1);
  static const Color warning = Color(0xFFB7791F);
  static const Color warningContainer = Color(0xFFFDF5E6);
  static const Color danger = Color(0xFFC53030);
  static const Color dangerContainer = Color(0xFFFDECEC);

  // Dark mode
  static const Color darkBackground = Color(0xFF0F1923);
  static const Color darkSurface = Color(0xFF162432);
  static const Color darkSurfaceVariant = Color(0xFF1F3245);
  static const Color darkBorder = Color(0xFF2B4258);
  static const Color darkPrimary = Color(0xFF8AB8EB);
  static const Color darkPrimaryContainer = Color(0xFF1D3E61);
  static const Color darkTextPrimary = Color(0xFFEAF2FA);
  static const Color darkTextSecondary = Color(0xFFA7BACD);

  // Semantic accents (Dark — accessible contrast)
  static const Color darkSuccess = Color(0xFF68D3B8);
  static const Color darkSuccessContainer = Color(0xFF14332C);
  static const Color darkWarning = Color(0xFFF6AD55);
  static const Color darkWarningContainer = Color(0xFF332512);
  static const Color darkDanger = Color(0xFFFC8181);
  static const Color darkDangerContainer = Color(0xFF3A1A1D);

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color successBg(BuildContext context) =>
      _isDark(context) ? darkSuccessContainer : successContainer;

  static Color successFg(BuildContext context) =>
      _isDark(context) ? darkSuccess : success;

  static Color warningBg(BuildContext context) =>
      _isDark(context) ? darkWarningContainer : warningContainer;

  static Color warningFg(BuildContext context) =>
      _isDark(context) ? darkWarning : warning;

  static Color dangerBg(BuildContext context) =>
      _isDark(context) ? darkDangerContainer : dangerContainer;

  static Color dangerFg(BuildContext context) =>
      _isDark(context) ? darkDanger : danger;
}
