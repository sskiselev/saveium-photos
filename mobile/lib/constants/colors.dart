import 'package:flutter/material.dart';

enum ImmichColorPreset { indigo, deepPurple, pink, red, orange, yellow, lime, green, cyan, slateGray }

// SAVEIUM DS04 / Foundation 01 and Image Layer 01.
const Color immichBrandColorLight = Color(0xFF245A59);
const Color immichBrandColorDark = Color(0xFFB9D7E8);

abstract final class SaveiumColors {
  static const chalk = Color(0xFFF8F8F5);
  static const carbon = Color(0xFF222B2B);
  static const pine = Color(0xFF245A59);
  static const fog = Color(0xFFDFE9E5);
  static const sand = Color(0xFFE9DFD1);
  static const night = Color(0xFF0D1B24);
  static const ice = Color(0xFFB9D7E8);
  static const steel = Color(0xFF638BA4);
  static const textMuted = Color(0xFF52615E);
  static const divider = Color(0xFFD4DBD6);
  static const controlBorder = Color(0xFF788781);
  static const error = Color(0xFFA22D30);
  static const warning = Color(0xFF775014);
  static const success = Color(0xFF276247);
}
const Color whiteOpacity75 = Color.fromRGBO(255, 255, 255, 0.75);
