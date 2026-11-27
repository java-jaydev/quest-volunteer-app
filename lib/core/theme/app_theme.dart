import 'package:material_ui/material_ui.dart';

/// Colors and text styles live here so the palette can be swapped in one place.
///
/// Active palette is the Toss-like green. Set [useTealPalette] to true for the
/// alternative teal:
/// accent #0E9A9A, dark #0C7F7F, soft #E6F6F6.
class AppColors {
  const AppColors._();

  static const useTealPalette = false;

  // Green (active): accent #00C47A, dark #00A366, soft #E8F9F2.
  // Teal (alternative): accent #0E9A9A, dark #0C7F7F, soft #E6F6F6.
  static const accent = Color(useTealPalette ? 0xFF0E9A9A : 0xFF00C47A);
  static const accentDark = Color(useTealPalette ? 0xFF0C7F7F : 0xFF00A366);
  static const accentSoft = Color(useTealPalette ? 0xFFE6F6F6 : 0xFFE8F9F2);

  static const background = Color(0xFFFFFFFF);
  static const section = Color(0xFFF2F4F6);
  static const text = Color(0xFF191F28);
  static const secondary = Color(0xFF6B7684);
  static const tertiary = Color(0xFF8B95A1);
  static const line = Color(0xFFE5E8EB);
  static const pending = Color(0xFFD98900);
  static const pendingSoft = Color(0xFFFFF6E8);

  static const patrol = Color(0xFF4C6A9A);
  static const patrolSoft = Color(0xFFEAF0FA);
  static const plog = Color(0xFFE0922F);
  static const plogSoft = Color(0xFFFFF4E5);
  static const you = Color(0xFF3B82F6);
  static const danger = Color(0xFFD14343);
  static const dangerSoft = Color(0xFFFDECEC);
  static const chip = Color(0xFF191F28);
}

class AppText {
  const AppText._();

  static const family = 'Pretendard';

  static const display = TextStyle(
    fontFamily: family,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.8,
    color: AppColors.text,
  );

  static const title = TextStyle(
    fontFamily: family,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    height: 1.3,
    letterSpacing: -0.4,
    color: AppColors.text,
  );

  static const section = TextStyle(
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.35,
    letterSpacing: -0.3,
    color: AppColors.text,
  );

  static const body = TextStyle(
    fontFamily: family,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    height: 1.45,
    color: AppColors.text,
  );

  static const bodyStrong = TextStyle(
    fontFamily: family,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 1.4,
    color: AppColors.text,
  );

  static const sub = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.45,
    color: AppColors.secondary,
  );

  static const caption = TextStyle(
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.secondary,
  );

  static const micro = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.secondary,
  );

  static const timer = TextStyle(
    fontFamily: family,
    fontSize: 40,
    fontWeight: FontWeight.w700,
    height: 1.1,
    letterSpacing: -1.2,
    fontFeatures: [FontFeature.tabularFigures()],
    color: AppColors.text,
  );
}

class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.accent,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.accent,
      onPrimary: Colors.white,
      secondary: AppColors.accentDark,
      onSecondary: Colors.white,
      surface: AppColors.background,
      onSurface: AppColors.text,
      error: AppColors.danger,
      onError: Colors.white,
    );

    final radius = BorderRadius.circular(14);
    final fieldBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: const BorderSide(color: AppColors.line),
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: AppText.family,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      dividerColor: AppColors.line,
      splashColor: AppColors.accentSoft,
      textTheme: const TextTheme(
        bodyMedium: AppText.body,
        bodyLarge: AppText.body,
        titleLarge: AppText.title,
        headlineMedium: AppText.display,
      ).apply(bodyColor: AppColors.text, displayColor: AppColors.text),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppText.section,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.section,
          disabledForegroundColor: AppColors.tertiary,
          minimumSize: const Size.fromHeight(56),
          textStyle: AppText.bodyStrong.copyWith(color: Colors.white),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.text,
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: AppColors.line),
          textStyle: AppText.bodyStrong,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.text,
          textStyle: AppText.caption.copyWith(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: AppText.body.copyWith(color: AppColors.tertiary),
        labelStyle: AppText.caption,
        border: fieldBorder,
        enabledBorder: fieldBorder,
        focusedBorder: fieldBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.accent, width: 1.4),
        ),
        errorBorder: fieldBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.danger),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: AppColors.background,
        indicatorColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppText.micro.copyWith(
            color: selected ? AppColors.accent : AppColors.tertiary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: selected ? AppColors.accent : AppColors.tertiary,
          );
        }),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.text,
        contentTextStyle: AppText.caption.copyWith(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
