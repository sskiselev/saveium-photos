import 'package:flutter/material.dart';

/// Functional loading feedback; no rotating brand or decorative gradient.
class ImmichLoadingIndicator extends StatelessWidget {
  final double? borderRadius;

  const ImmichLoadingIndicator({super.key, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: 32,
      child: CircularProgressIndicator(strokeWidth: 3),
    );
  }
}
