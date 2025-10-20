import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/product/views/productViewsDetalis.dart';
import 'package:hungry/shared/custom_text.dart';

class CartItem extends StatelessWidget {
  final String image;
  final String title;
  final String descrabtion;
  final String rating;
  const CartItem({
    super.key,
    required this.image,
    required this.title,
    required this.descrabtion,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => productDetalis()),
        );
      },
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('$image', width: 120),

              Gap(10),
              CustomText(text: '$title', fontWeight: FontWeight.bold),

              CustomText(text: '$descrabtion', fontSize: 14),
              Expanded(
                child: Row(
                  children: [
                    CustomText(text: '⭐$rating', fontWeight: FontWeight.bold),
                    Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        CupertinoIcons.heart,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
