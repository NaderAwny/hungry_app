import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class SpiceSlider extends StatefulWidget {
  final double value;
  final ValueChanged<double> onChanged;
  final String? imagedeatils;

  SpiceSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.imagedeatils,
  });

  @override
  State<SpiceSlider> createState() => _SpiceSliderState();
}

class _SpiceSliderState extends State<SpiceSlider> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (widget.imagedeatils != null)
          Image.network(widget.imagedeatils!, height: 150),
        Spacer(),

        Column(
          children: [
            CustomText(
              text:
                  'Customize Your Burger\n to Your Tastes.\n Ultimate Experience',
            ),
            Slider(
              min: 0,
              max: 1,

              value: widget.value,
              activeColor: AppColors.primaryColor,
              onChanged: widget.onChanged,
            ),

            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                CustomText(text: ' 🥶 '),
                Gap(100),
                CustomText(text: ' 🌶 '),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
