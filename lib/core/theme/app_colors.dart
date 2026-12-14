import 'package:material_ui/material_ui.dart';

/// Official color palette for the Coolie No. 1 Passenger App.
/// Values are taken from the Passenger Design System.
abstract final class AppColors {
  // Brand colors
  static const Color primary = Color(0xFFC62828);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryHover = Color(0xFF93000E);
  static const Color onPrimaryHover = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFFFEDEA);
  static const Color onPrimaryContainer = Color(0xFF690007);
  static const Color secondaryRed = Color(0xFFE53935);

  // Background colors
  static const Color background = Color(0xFFF8F9FB);
  static const Color onBackground = Color(0xFF242424);

  // Surface colors
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF242424);
  static const Color surfaceContainerLow = Color(0xFFF8F9FB);
  static const Color surfaceContainer = Color(0xFFF2F0F0);
  static const Color surfaceContainerHigh = Color(0xFFE8E8E8);

  // Text colors
  static const Color onSurfaceVariant = Color(0xFF5E5E5E);
  static const Color secondaryText = Color(0xFF747474);

  // Border colors
  static const Color outline = Color(0xFFE8E8E8);
  static const Color outlineStrong = Color(0xFFC7C6C6);

  // Success colors
  static const Color success = Color(0xFF006E2D);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFC5FFC8);
  static const Color onSuccessContainer = Color(0xFF002109);

  // Warning colors
  static const Color warning = Color(0xFF904D00);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFFEDE3);
  static const Color onWarningContainer = Color(0xFF2F1500);
  static const Color warningAccent = Color(0xFFD97707);

  // Error colors
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF410002);
}
