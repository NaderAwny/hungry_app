import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/widget/custom_buttom.dart';
import 'package:hungry/features/product/widget/spice_Slider.dart';
import 'package:hungry/features/product/widget/topping_Product.dart';
import 'package:hungry/shared/costom_Buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class productDetalis extends StatefulWidget {
  @override
  State<productDetalis> createState() => _productDetalisState();
}

class _productDetalisState extends State<productDetalis> {
  double value = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white,scrolledUnderElevation: 0,),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SpiceSlider(
              value: value,
              onChanged: (v) {
                setState(() {
                  value = v;
                });
              },
            ),
            Gap(30),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: CustomText(
                text: 'Toppings',
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
        
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
        
              child: Row(
                children: List.generate(6, (Index) {
                  return ToppingProduct(
                    image: 'assets/toping/toping.png',
                    topping: 'Tomato',
                  );
                }),
              ),
            ),
            Gap(20),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: CustomText(
                text: 'Side options',
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            Gap(10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
        
              child: Row(
                children: List.generate(6, (Index) {
                  return ToppingProduct(
                    image: 'assets/toping/toping.png',
                    topping: 'Fires',
                  );
                }),
              ),
            ),
            Gap(150),
      

      
          ],
        ),
      ),

       bottomSheet: Container(
        height: 120,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20), // كيرفات ناعمة فوق
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 15,
              offset: const Offset(0, -5), // ظل خفيف من فوق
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
                butoomName: 'Add To Cart',
                onTap: () {
                }, hight: 55, weight: 150, color: AppColors.primaryColor,
              )
            ]
          )
        )
       )
    );
  }
}
