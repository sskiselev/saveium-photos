import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immich_mobile/constants/colors.dart';
import 'package:immich_mobile/theme/color_scheme.dart';
import 'package:immich_mobile/theme/theme_data.dart';

double contrast(Color a, Color b) {
  final l1 = a.computeLuminance();
  final l2 = b.computeLuminance();
  return l1 > l2 ? (l1 + 0.05) / (l2 + 0.05) : (l2 + 0.05) / (l1 + 0.05);
}

void main() {
  test('default preset preserves SAVEIUM brand surfaces', () {
    final theme = ImmichColorPreset.indigo.themeOfPreset;
    expect(theme.light.surface, SaveiumColors.chalk);
    expect(theme.light.primary, SaveiumColors.pine);
    expect(theme.dark.surface, SaveiumColors.night);
    expect(theme.dark.primary, SaveiumColors.ice);
  });

  test('text and primary actions meet minimum contrast in both themes', () {
    for (final scheme in [saveiumBrandTheme.light, saveiumBrandTheme.dark]) {
      expect(contrast(scheme.onSurface, scheme.surface), greaterThanOrEqualTo(4.5));
      expect(contrast(scheme.onPrimary, scheme.primary), greaterThanOrEqualTo(4.5));
      expect(contrast(scheme.onSurfaceVariant, scheme.surface), greaterThanOrEqualTo(4.5));
      expect(contrast(scheme.outline, scheme.surface), greaterThanOrEqualTo(3));
      final theme = getThemeData(colorScheme: scheme, locale: const Locale('ru'));
      expect(theme.scaffoldBackgroundColor, scheme.surface);
    }
  });
}
