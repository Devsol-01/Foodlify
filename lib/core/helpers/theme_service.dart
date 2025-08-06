import 'package:flutter/material.dart';
import 'package:foodlify/core/helpers/helpers.dart';
import 'package:get/get.dart';

// Enum for Theme Modes
enum AppThemeMode { system, light, dark }

ThemeService get themeService => Get.find();

class ThemeService {
  Logger logger = Logger('ThemeService');

  static final ThemeService _cache = ThemeService._internal();

  factory ThemeService() {
    return _cache;
  }

  ThemeService._internal() {
    init();
  }

  Future<dynamic> init() async {
    logger.log("intialiazing Theme service...");
    currentThemeMode.value = _getTheme();
  }

  // Observable variable for theme mode
  Rx<AppThemeMode> currentThemeMode = AppThemeMode.system.obs;

  // HiveBox for storing the theme setting
  // final Box<dynamic> settingsHiveBox = Hive.box('settings');

  // Getting Theme State From HiveBox and Set it to the ThemeMode this will be used in main_old.dart file
  ThemeMode get themeStateFromSetting {
    switch (_getTheme()) {
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.system:
      default:
        return ThemeMode.system;
    }
  }

  // @override
  // void onInit() {
  //   // Getting the Theme State from the Hive Box and save it to the variable
  //   currentThemeMode.value = _getTheme();
  //   super.onInit();
  // }

  // Private Method to Get HiveBox Storage theme Setting value and Return it
  AppThemeMode _getTheme() {
    String? themeModeString = storageService.fetch(
      'themeMode',
    );
    switch (themeModeString) {
      case 'dark':
        return AppThemeMode.dark;
      case 'light':
        return AppThemeMode.light;
      case 'system':
      default:
        return AppThemeMode.system;
    }
  }

  // Private Method to update HiveBox Storage theme Setting value
  void _updateThemeSetting(AppThemeMode themeMode) {
    storageService.insert('themeMode', themeMode.name);
  }

  // Method to change the Theme State when the user calls it via Theme Change Button
  void changeTheme(AppThemeMode themeMode) {
    currentThemeMode.value = themeMode;
    _updateThemeSetting(themeMode);
    _changeThemeMode(themeStateFromSetting);
  }

  // Private Method to change theme
  void _changeThemeMode(ThemeMode themeMode) => Get.changeThemeMode(themeMode);
}
