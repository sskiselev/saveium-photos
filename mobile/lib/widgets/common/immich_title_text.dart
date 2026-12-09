import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:immich_mobile/extensions/build_context_extensions.dart';

class ImmichTitleText extends StatelessWidget {
  final double fontSize;

  const ImmichTitleText({super.key, this.fontSize = 48});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      context.isDarkTheme ? 'assets/saveium-v2-3-wordmark-dark.svg' : 'assets/saveium-v2-3-wordmark-light.svg',
      width: fontSize * 4,
      semanticsLabel: 'Saveium Photos',
      fit: BoxFit.contain,
    );
  }
}
