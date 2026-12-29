import 'package:material_ui/material_ui.dart';
import 'package:melody/theme/app_colors.dart';

const OutlineInputBorder _fieldBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(25)),
  borderSide: BorderSide(color: AppColors.accent, width: 1.4),
);

const OutlineInputBorder _fieldErrorBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(25)),
  borderSide: BorderSide(color: AppColors.error, width: 1.4),
);

ThemeData getApplicationTheme() {
  return ThemeData(
    fontFamily: 'Poppins',
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: AppColors.accent,
      onPrimary: AppColors.title,
      secondary: AppColors.link,
      onSecondary: AppColors.title,
      surface: AppColors.background,
      onSurface: AppColors.title,
      error: AppColors.error,
      onError: AppColors.white,
    ),
    scaffoldBackgroundColor: AppColors.background,
    canvasColor: AppColors.background,
    dividerColor: AppColors.line,
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.title,
        fontSize: 34,
        fontWeight: FontWeight.w800,
        height: 1.15,
        letterSpacing: -0.4,
      ),
      titleMedium: TextStyle(
        color: AppColors.title,
        fontSize: 20,
        fontWeight: FontWeight.w800,
        height: 1.2,
      ),
      bodyLarge: TextStyle(
        color: AppColors.title,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: TextStyle(
        color: AppColors.subtitle,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        color: AppColors.hint,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.title,
        disabledBackgroundColor: AppColors.inactiveDot,
        disabledForegroundColor: AppColors.hint,
        elevation: 0,
        shadowColor: Colors.transparent,
        minimumSize: const Size(double.infinity, 58),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      contentPadding: EdgeInsets.symmetric(vertical: 18),
      hintStyle: TextStyle(
        color: AppColors.hint,
        fontSize: 15,
        fontWeight: FontWeight.w400,
      ),
      errorStyle: TextStyle(
        color: AppColors.error,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      prefixIconColor: AppColors.hint,
      suffixIconColor: AppColors.hint,
      border: _fieldBorder,
      enabledBorder: _fieldBorder,
      focusedBorder: _fieldBorder,
      errorBorder: _fieldErrorBorder,
      focusedErrorBorder: _fieldErrorBorder,
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.accent;
        }
        return AppColors.white;
      }),
      checkColor: const WidgetStatePropertyAll(AppColors.white),
      side: const BorderSide(color: AppColors.accent, width: 1.6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.title,
      unselectedItemColor: AppColors.hint,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.accent,
      foregroundColor: AppColors.title,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 20,
        color: AppColors.title,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
