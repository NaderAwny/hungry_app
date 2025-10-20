import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/home/widgets/cart_home.dart';
import 'package:hungry/features/home/widgets/food_Catogrey.dart';
import 'package:hungry/features/home/widgets/search.dart';
import 'package:hungry/features/home/widgets/user_header.dart';
import 'package:hungry/features/product/views/productViewsDetalis.dart';
import 'package:hungry/shared/custom_text.dart';

class HomeViews extends StatefulWidget {
  @override
  State<HomeViews> createState() => _HomeViewsState();
}

class _HomeViewsState extends State<HomeViews> {
  int selectedindex = 0;
  List catogory = ['All', 'Combo', 'Sliders', 'Classic'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            // ✅ الجزء الثابت (الهيدر والسيرش)
            Gap(30),
            Userheader(),
            Gap(20),
            Search(),
            Gap(20),

            // ✅ Expanded عشان الجزء اللي بعد كده هو اللي يسكرول
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🟢 الكاتيجوري (بيسكرول مع الجريد)
                    FoodCatogrey(
                      selectedindex: selectedindex,
                      catogory: catogory,
                    ),
                    Gap(20),

                    // 🟢 الجريد بقى جوه السكرول
                    GridView.builder(
                      physics:
                          NeverScrollableScrollPhysics(), // عشان الجريد نفسه ما يسكرولش لوحده
                      shrinkWrap:
                          true, // لازم علشان ياخد حجمه الطبيعي جوا السكرول
                      itemCount: 6,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.74,
                      ),
                      itemBuilder: (context, index) {
                        return  CartItem(
                            image: 'assets/card/card.png',
                            title: 'Chessburger',
                            descrabtion: 'Wendy\'s Burger',
                            rating: '4.9 ',
                          );
                        
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
     ),
);
}
}
