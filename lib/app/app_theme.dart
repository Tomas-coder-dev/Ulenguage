import 'package:flutter/material.dart';
import '../core/colors.dart';

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'SF Pro Display',
  scaffoldBackgroundColor: AppColors.background,
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.primaryForeground,
    secondary: AppColors.secondary,
    onSecondary: AppColors.foreground,
    error: AppColors.destructive,
    onError: AppColors.primaryForeground,
    // 'background' y 'onBackground' están deprecados: usa surface y onSurface en su lugar
    surface: AppColors.card,
    onSurface: AppColors.foreground,
  ),
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
      color: AppColors.foreground,
      fontWeight: FontWeight.bold,
      fontFamily: 'SF Pro Display',
    ),
    bodyLarge: TextStyle(
      color: AppColors.foreground,
      fontFamily: 'SF Pro Display',
    ),
    labelLarge: TextStyle(
      color: AppColors.primary,
      fontFamily: 'SF Pro Display',
    ),
  ),
  cardColor: AppColors.card,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.background,
    foregroundColor: AppColors.foreground,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontFamily: 'SF Pro Display',
      fontWeight: FontWeight.bold,
      fontSize: 20,
      color: AppColors.foreground,
    ),
    iconTheme: IconThemeData(color: AppColors.primary),
  ),
  iconTheme: const IconThemeData(color: AppColors.primary),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.secondary,
    border: const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide.none,
    ),
    focusedBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide(color: AppColors.primary),
    ),
    hintStyle: const TextStyle(
      color: AppColors.mutedForeground,
      fontFamily: 'SF Pro Display',
    ),
    labelStyle: const TextStyle(
      color: AppColors.foreground,
      fontFamily: 'SF Pro Display',
    ),
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: AppColors.primary,
    linearTrackColor: AppColors.secondary,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.primaryForeground,
    elevation: 2,
    shape: CircleBorder(),
  ),
  dividerColor: AppColors.secondary,
  snackBarTheme: SnackBarThemeData(
    backgroundColor: AppColors.primary,
    contentTextStyle: const TextStyle(
      color: AppColors.primaryForeground,
      fontFamily: 'SF Pro Display',
    ),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
);
