import 'package:flutter/material.dart';

class OrderSummary extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? fontWeight;
  final double? fontSize;

  final String? price;

  bool san = true;

  final FontWeight? fontWeight2;

  final double? fontSize2;
  final int? time;
  OrderSummary({
    super.key,
    required this.text,
    this.color,
    this.fontWeight,
    this.fontSize,
    this.price,
    required this.san,
    this.fontWeight2,
    this.fontSize2,
    this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            color: color,
            fontWeight: fontWeight,
          ),
        ),
        Spacer(),

        Text(
          '${san ? '$price\$' : '$time min'}',
          style: TextStyle(
            fontSize: fontSize2,
            color: color,
            fontWeight: fontWeight2,
          ),
        ),
      ],
    );
  }
}
