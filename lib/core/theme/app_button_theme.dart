import 'package:flutter/material.dart';
import 'app_radius.dart';

class AppButtonTheme {
  AppButtonTheme._();

  static ElevatedButtonThemeData elevated =
      ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      minimumSize: const Size.fromHeight(56),

      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppRadius.md,
        ),
      ),

      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}