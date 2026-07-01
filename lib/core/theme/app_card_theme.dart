import 'package:flutter/material.dart';
import 'app_radius.dart';

class AppCardTheme {
  AppCardTheme._();

  static CardThemeData light = CardThemeData(
    color: Colors.white,
    elevation: 0,

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.xl),
    ),

    shadowColor: Colors.black12,

    margin: EdgeInsets.zero,
  );
}