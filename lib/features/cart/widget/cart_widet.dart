import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/costom_Buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class CartWidet extends StatelessWidget {
  final String imageCart;
  final String titleCart;
  final String desc;
  final Function()? add;
  final Function()? minus;
  final int counter;
  final Function()? remove;

  const CartWidet({
    super.key,
    required this.imageCart,
    required this.titleCart,
    required this.desc,
    this.add,
    this.minus,
    required this.counter,
    this.remove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Image.network(imageCart, width: 90),

                CustomText(text: titleCart, fontWeight: FontWeight.w600),
                CustomText(
                  text: desc,
                  color: Color(0xff3C2F2F),
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
            Spacer(),

            Column(
              children: [
                Gap(15),
                Row(
                  children: [
                    GestureDetector(
                      onTap: minus,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: AppColors.primaryColor,
                        child: Icon(CupertinoIcons.minus, color: Colors.white),
                      ),
                    ),
                    Gap(20),

                    CustomText(
                      text: '$counter',
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                    Gap(20),
                    GestureDetector(
                      onTap: add,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: AppColors.primaryColor,
                        child: Icon(CupertinoIcons.add, color: Colors.white),
                      ),
                    ),
                  ],
                ),

                Gap(30),
                CostomButtom(
                  butoomName: 'Remove',
                  onTap: remove,
                  hight: 38,
                  weight: 110,
                  color: AppColors.primaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
