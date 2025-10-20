import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class FoodCatogrey extends StatefulWidget {
  late int selectedindex;
  List catogory = [];

  FoodCatogrey({
    super.key,
    required this.selectedindex,
    required this.catogory,
  });

  @override
  State<FoodCatogrey> createState() => _FoodCatogreyState();
}

class _FoodCatogreyState extends State<FoodCatogrey> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(widget.catogory.length, (index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                widget.selectedindex = index;
              });
            },
            child: Container(
              margin: EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: widget.selectedindex == index
                    ? AppColors.primaryColor
                    : Color(0xffF3F4F6),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(horizontal: 22, vertical: 15),
              child: CustomText(
                text: widget.catogory[index],
                fontWeight: FontWeight.w600,
                color: widget.selectedindex == index
                    ? Colors.white
                    : Color(0xff6A6A6A),
              ),
            ),
          );
        }),
      ),
    );
  }
}
