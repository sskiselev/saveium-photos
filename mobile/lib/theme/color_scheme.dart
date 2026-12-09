import 'package:flutter/material.dart';
import 'package:immich_mobile/constants/colors.dart';
import 'package:immich_mobile/theme/theme_data.dart';

// Dark surface steps and dark semantic roles are proposed adaptations for QA.
final saveiumBrandTheme = ImmichTheme(
  light: ColorScheme.fromSeed(seedColor: SaveiumColors.pine).copyWith(
    primary: SaveiumColors.pine,
    onPrimary: Colors.white,
    primaryContainer: SaveiumColors.fog,
    onPrimaryContainer: SaveiumColors.pine,
    secondary: SaveiumColors.pine,
    onSecondary: Colors.white,
    secondaryContainer: SaveiumColors.fog,
    onSecondaryContainer: SaveiumColors.carbon,
    tertiary: SaveiumColors.warning,
    onTertiary: Colors.white,
    tertiaryContainer: SaveiumColors.sand,
    onTertiaryContainer: SaveiumColors.carbon,
    surface: SaveiumColors.chalk,
    onSurface: SaveiumColors.carbon,
    onSurfaceVariant: SaveiumColors.textMuted,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Colors.white,
    surfaceContainer: SaveiumColors.fog,
    surfaceContainerHigh: SaveiumColors.fog,
    surfaceContainerHighest: SaveiumColors.divider,
    surfaceDim: SaveiumColors.divider,
    surfaceBright: SaveiumColors.chalk,
    outline: SaveiumColors.controlBorder,
    outlineVariant: SaveiumColors.divider,
    error: SaveiumColors.error,
    onError: Colors.white,
    inverseSurface: SaveiumColors.carbon,
    onInverseSurface: SaveiumColors.chalk,
    inversePrimary: SaveiumColors.ice,
    surfaceTint: Colors.transparent,
  ),
  dark: ColorScheme.fromSeed(seedColor: SaveiumColors.pine, brightness: Brightness.dark).copyWith(
    primary: SaveiumColors.ice,
    onPrimary: SaveiumColors.night,
    primaryContainer: SaveiumColors.pine,
    onPrimaryContainer: Colors.white,
    secondary: SaveiumColors.ice,
    onSecondary: SaveiumColors.night,
    secondaryContainer: SaveiumColors.pine,
    onSecondaryContainer: SaveiumColors.chalk,
    tertiary: SaveiumColors.sand,
    onTertiary: SaveiumColors.night,
    surface: SaveiumColors.night,
    onSurface: SaveiumColors.chalk,
    onSurfaceVariant: SaveiumColors.ice,
    surfaceContainerLowest: const Color(0xFF09141B),
    surfaceContainerLow: const Color(0xFF11232D),
    surfaceContainer: const Color(0xFF152A35),
    surfaceContainerHigh: const Color(0xFF1C3541),
    surfaceContainerHighest: const Color(0xFF26424E),
    surfaceDim: SaveiumColors.night,
    surfaceBright: const Color(0xFF26424E),
    outline: SaveiumColors.steel,
    outlineVariant: const Color(0xFF385563),
    error: const Color(0xFFFFB4AB),
    onError: const Color(0xFF601416),
    inverseSurface: SaveiumColors.chalk,
    onInverseSurface: SaveiumColors.carbon,
    inversePrimary: SaveiumColors.pine,
    surfaceTint: Colors.transparent,
  ),
);

final Map<ImmichColorPreset, ImmichTheme> _themePresets = {
  // Keep the persisted enum name for compatibility with existing installs.
  ImmichColorPreset.indigo: saveiumBrandTheme,
  ImmichColorPreset.deepPurple: ImmichTheme(
    light: ColorScheme.fromSeed(seedColor: const Color(0xFF6F43C0)),
    dark: ColorScheme.fromSeed(seedColor: const Color(0xFFD3BBFF), brightness: Brightness.dark),
  ),
  ImmichColorPreset.pink: ImmichTheme(
    light: ColorScheme.fromSeed(seedColor: const Color(0xFFED79B5)),
    dark: ColorScheme.fromSeed(seedColor: const Color(0xFFED79B5), brightness: Brightness.dark),
  ),
  ImmichColorPreset.red: ImmichTheme(
    light: ColorScheme.fromSeed(seedColor: const Color(0xFFC51C16)),
    dark: ColorScheme.fromSeed(seedColor: const Color(0xFFD3302F), brightness: Brightness.dark),
  ),
  ImmichColorPreset.orange: ImmichTheme(
    light: ColorScheme.fromSeed(
      seedColor: const Color(0xffff5b01),
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    ),
    dark: ColorScheme.fromSeed(
      seedColor: const Color(0xFFCC6D08),
      brightness: Brightness.dark,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    ),
  ),
  ImmichColorPreset.yellow: ImmichTheme(
    light: ColorScheme.fromSeed(seedColor: const Color(0xFFFFB400)),
    dark: ColorScheme.fromSeed(seedColor: const Color(0xFFFFB400), brightness: Brightness.dark),
  ),
  ImmichColorPreset.lime: ImmichTheme(
    light: ColorScheme.fromSeed(seedColor: const Color(0xFFCDDC39)),
    dark: ColorScheme.fromSeed(seedColor: const Color(0xFFCDDC39), brightness: Brightness.dark),
  ),
  ImmichColorPreset.green: ImmichTheme(
    light: ColorScheme.fromSeed(seedColor: const Color(0xFF18C249)),
    dark: ColorScheme.fromSeed(seedColor: const Color(0xFF18C249), brightness: Brightness.dark),
  ),
  ImmichColorPreset.cyan: ImmichTheme(
    light: ColorScheme.fromSeed(seedColor: const Color(0xFF00BCD4)),
    dark: ColorScheme.fromSeed(seedColor: const Color(0xFF00BCD4), brightness: Brightness.dark),
  ),
  ImmichColorPreset.slateGray: ImmichTheme(
    light: ColorScheme.fromSeed(seedColor: const Color(0xFF696969), dynamicSchemeVariant: DynamicSchemeVariant.neutral),
    dark: ColorScheme.fromSeed(
      seedColor: const Color(0xff696969),
      brightness: Brightness.dark,
      dynamicSchemeVariant: DynamicSchemeVariant.neutral,
    ),
  ),
};

extension ImmichColorModeExtension on ImmichColorPreset {
  ImmichTheme get themeOfPreset => _themePresets[this]!;
}
