import 'package:flutter/material.dart';

const Color kBackgroundColor = Color(0xFF121212);
const Color kSurfaceColor = Color(0xFF1E1E2E);
const Color kCardColor = Color(0xFF252538);
const Color kPrimaryColor = Color(0xFF5C6CFF);
const Color kPrimaryLight = Color(0xFF7E8BFF);
const Color kAccentColor = Color(0xFF00D1FF);
const Color kIncomeColor = Color(0xFF00C853);
const Color kExpenseColor = Color(0xFFFF5252);
const Color kTextPrimary = Color(0xFFFFFFFF);
const Color kTextSecondary = Color(0xFFB0B0C8);
const Color kDividerColor = Color(0xFF2E2E42);
const Color kLightBackgroundColor = Color(0xFFF5F7FC);
const Color kLightSurfaceColor = Color(0xFFFFFFFF);
const Color kLightCardColor = Color(0xFFFFFFFF);
const Color kLightTextPrimary = Color(0xFF101623);
const Color kLightTextSecondary = Color(0xFF5F6472);
const Color kLightDividerColor = Color(0xFFE4E8F0);

const Map<String, Color> categoryColors = <String, Color>{
  'Food': Color(0xFFFF6B6B),
  'Transport': Color(0xFF4ECDC4),
  'Shopping': Color(0xFFFFD166),
  'Health': Color(0xFF6BCB77),
  'Entertainment': Color(0xFFFF9F43),
  'Bills': Color(0xFF8E66FF),
  'Education': Color(0xFF48DBFB),
  'Other': Color(0xFFA29BFE),
};

bool isDarkMode(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark;

Color appCardColor(BuildContext context) =>
    isDarkMode(context) ? kCardColor : kLightCardColor;

Color appTextPrimary(BuildContext context) =>
    isDarkMode(context) ? kTextPrimary : kLightTextPrimary;

Color appTextSecondary(BuildContext context) =>
    isDarkMode(context) ? kTextSecondary : kLightTextSecondary;

Color appDividerColor(BuildContext context) =>
    isDarkMode(context) ? kDividerColor : kLightDividerColor;

ThemeData get appDarkTheme {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: kBackgroundColor,
    colorScheme: const ColorScheme.dark(
      primary: kPrimaryColor,
      secondary: kAccentColor,
      surface: kSurfaceColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: kBackgroundColor,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: kTextPrimary,
        fontSize: 22,
        fontWeight: FontWeight.w700,
      ),
      iconTheme: IconThemeData(color: kTextPrimary),
    ),
    cardTheme: const CardThemeData(
      color: kCardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(18)),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: kSurfaceColor,
      selectedItemColor: kPrimaryColor,
      unselectedItemColor: kTextSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: kPrimaryColor,
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kCardColor,
      hintStyle: const TextStyle(color: kTextSecondary),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: kDividerColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: kPrimaryColor, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: kExpenseColor),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
      ),
    ),
  );
}

ThemeData get appLightTheme {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: kLightBackgroundColor,
    colorScheme: const ColorScheme.light(
      primary: kPrimaryColor,
      secondary: kAccentColor,
      surface: kLightSurfaceColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: kLightBackgroundColor,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: kLightTextPrimary,
        fontSize: 22,
        fontWeight: FontWeight.w700,
      ),
      iconTheme: IconThemeData(color: kLightTextPrimary),
    ),
    cardTheme: const CardThemeData(
      color: kLightCardColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(18)),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: kLightSurfaceColor,
      selectedItemColor: kPrimaryColor,
      unselectedItemColor: kLightTextSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: kPrimaryColor,
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kLightCardColor,
      hintStyle: const TextStyle(color: kLightTextSecondary),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: kLightDividerColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: kPrimaryColor, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: kExpenseColor),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
      ),
    ),
  );
}
