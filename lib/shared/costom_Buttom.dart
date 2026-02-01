import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class CostomButtom extends StatelessWidget {
  final String butoomName;
  final double hight;
  final double weight;
  final Function()? onTap;
  final Color color;
  final double?Radius;
  CostomButtom({
    super.key,
    required this.butoomName,
    required this.onTap,
    required this.hight,
    required this.weight,
     required this.color,
     this.Radius,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: hight,
          width: weight,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(Radius??16),
          ),
          child: Center(
            child: CustomText(
              text: butoomName,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
