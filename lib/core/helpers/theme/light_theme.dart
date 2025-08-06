import 'package:flutter/material.dart';
import 'package:foodlify/core/constants/colors.dart';

ThemeData LightThemeData() {
  return ThemeData(
    useMaterial3: true,
    primaryColor: primaryColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: pureWhite,
      // surfaceTintColor: Colors.transparent,
      // color: primaryColor,
    ),
    scaffoldBackgroundColor: pureWhite,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    iconTheme: const IconThemeData(
      color: blackColor,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.transparent,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: pureWhite,
    ),
    primaryColorLight: primaryColor,
    // primaryColor: primaryColor,
    colorScheme: ColorScheme.fromSwatch().copyWith(
      // accentColor: primaryColor,
      secondary: primaryColor,
      primary: blackColor,
      brightness: Brightness.light,
      surface: primaryColor,
    ),
  );
}
