// title_text.dart
import 'package:flutter/material.dart';

class TitlesTextWidget extends StatelessWidget {
  const TitlesTextWidget({
    super.key,
    required this.label,
    this.fontSize = 20,
    this.color,
    this.maxLines,
    this.fontWeight = FontWeight.w700,
  });

  final String label;
  final double fontSize;
  final Color? color;
  final int? maxLines;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Text(
      label,
      maxLines: maxLines,
      style: TextStyle(
        color: color ?? colorScheme.onSurface,
        fontSize: fontSize,
        fontWeight: fontWeight,
        fontFamily: 'Inter',
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}