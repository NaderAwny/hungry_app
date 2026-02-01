import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class FoodCatogrey extends StatelessWidget {
  final int selectedindex;
  final List<String> catogory;
  final ValueChanged<int> onSelected;

  const FoodCatogrey({
    super.key,
    required this.selectedindex,
    required this.catogory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(catogory.length, (index) {
          final bool isActive = selectedindex == index;
          return GestureDetector(
            onTap: () => onSelected(index),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color:
                    isActive ? AppColors.primaryColor : const Color(0xffF3F4F6),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
              child: CustomText(
                text: catogory[index],
                fontWeight: FontWeight.w600,
                color: isActive ? Colors.white : const Color(0xff6A6A6A),
              ),
            ),
          );
        }),
      ),
    );
  }
}
