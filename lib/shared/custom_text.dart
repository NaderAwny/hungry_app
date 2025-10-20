import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? fontWeight;
  final double? fontSize;

  const CustomText({super.key, required this.text, this.color, this.fontWeight, this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(text,
    textScaler: TextScaler.linear(1.0),
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }
}
