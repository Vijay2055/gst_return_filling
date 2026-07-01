import 'package:flutter/material.dart';

class AppShadows {
  AppShadows._();

  static const BoxShadow card = BoxShadow(
    color: Color(0x14000000),
    blurRadius: 30,
    spreadRadius: 0,
    offset: Offset(0, -4),
  );

  static const BoxShadow button = BoxShadow(
    color: Color(0x22000000),
    blurRadius: 12,
    offset: Offset(0, 4),
  );

  static const BoxShadow dialog = BoxShadow(
    color: Color(0x1A000000),
    blurRadius: 40,
    offset: Offset(0, 12),
  );
}