import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Original SAVEIUM Graphics 02 contours; the parent navigation owns semantics.
class SaveiumNavIcon extends StatelessWidget {
  final String name;
  final Color? color;
  final double size;

  const SaveiumNavIcon(this.name, {super.key, this.color, this.size = 24});

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? IconTheme.of(context).color ?? Theme.of(context).colorScheme.onSurface;
    return SvgPicture.asset(
      'assets/saveium-icon-$name.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
  }
}
