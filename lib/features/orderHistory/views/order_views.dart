import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/checkout/views/checkout_View.dart';
import 'package:hungry/shared/costom_Buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class Orderviews extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(scrolledUnderElevation: 0, backgroundColor: Colors.white),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // const Gap(40), // مسافة لطيفة من فوق

              // العناصر كلها
              Column(
                children: List.generate(15, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      bottom: 15.0,
                    ), // مسافة بين العناصر
                    child: Card(
                      color: Colors.white,
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                            
                                  children: [
                                    Image.asset('assets/card/card.png', width: 90),
                                  ],
                                ),
                                Spacer(),
                            
                                Column(
                                  children: [
                                    CustomText(
                                      text: 'Humberger',
                                      fontWeight: FontWeight.w600,
                                    ),
                                    Gap(3),
                                    CustomText(text: 'Qty: x3'),
                                    Gap(3),
                                    CustomText(text: 'price:20\$'),
                                  ],
                                ),
                              ],
                            ),
Gap(20),

CostomButtom(
                butoomName: 'Order Again',
                onTap: () {


                },
                hight: 45,
                weight: double.infinity,
                color: Colors.grey.shade400,
              ),

                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const Gap(120), // عشان آخر عنصر مايبقاش لازق في bottomSheet
            ],
          ),
        ),
      ),
    );
  }
}


/*
 CostomButtom(
                butoomName: 'Checkout',
                onTap: () {},
                hight: 55,
                weight: 150,
              ),
              */