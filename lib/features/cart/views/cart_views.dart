import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';

import 'package:hungry/features/cart/widget/cart_widet.dart';
import 'package:hungry/features/checkout/views/checkout_View.dart';
import 'package:hungry/shared/costom_Buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class CartViews extends StatefulWidget {
  @override
  State<CartViews> createState() => _CartViewsState();
}

class _CartViewsState extends State<CartViews> {
  List<int> count = [];
  int itemcont=15;
  @override
void initState(){
count=List.generate(itemcont, (_)=>1);
super.initState();



}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // لون خلفية ناعم

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Gap(40), // مسافة لطيفة من فوق

              // العناصر كلها
              Column(
                children: List.generate(itemcont, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15.0), // مسافة بين العناصر
                    child: CartWidet(
                      imageCart: 'assets/card/card.png',
                      titleCart: 'Hamburger',
                      desc: 'Veggie Burger',
                      counter: count[index],
                      add: () {
                        setState(() {
                          count[index]++;
                        });
                      },
                      minus: () {
                        setState(() {
                          if (count[index] > 1) count[index]--;
                        });
                      },
                    ),
                  );
                }),
              ),

              const Gap(120), // عشان آخر عنصر مايبقاش لازق في bottomSheet
            ],
          ),
        ),
      ),

      bottomSheet: Container(
        height: 80,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),  // كيرفات ناعمة فوق
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 25,
              offset: const Offset(0, -20), // ظل خفيف من فوق
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // الجزء بتاع الإجمالي
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  CustomText(
                    text: 'Total',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                //  Gap(5),
                  CustomText(
                    text: '\$18.9',
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),

              // زرار Checkout
              CostomButtom(
                butoomName: 'Checkout',
                onTap: () {


                  
Navigator.push(context, MaterialPageRoute(builder: (context)=>CheckoutView()));
                },
                hight: 55,
                weight: 150,
                color: AppColors.primaryColor,
              ),
            ],
          ),
        ),
     ),
);
}
}
