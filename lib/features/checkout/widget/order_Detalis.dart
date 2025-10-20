import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:hungry/features/checkout/widget/order_Summary.dart';
import 'package:hungry/shared/custom_text.dart';

class OrderDetalis extends StatelessWidget{
  
  const OrderDetalis({super.key});

  @override
  Widget build(BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
           CustomText(
              text: 'Order summary',
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            Gap(10),

            OrderSummary(
              san: true,
              text: 'Order',
              fontSize: 15,
              fontWeight: FontWeight.w500,
              price: 15,
              fontSize2: 17,
              fontWeight2: FontWeight.w400,
              color: Colors.grey.shade600,
            ),
            Gap(5),
            OrderSummary(
              san: true,
              text: 'Taxes',
              fontSize: 15,
              fontWeight: FontWeight.w500,
              price: 3.5,
              fontSize2: 17,
              fontWeight2: FontWeight.w400,
              color: Colors.grey.shade600,
            ),
            Gap(5),
            OrderSummary(
              san: true,
              text: 'Estimated delivery time:',
              fontSize: 15,
              fontWeight: FontWeight.w500,
              price: 2.4,
              fontSize2: 17,
              fontWeight2: FontWeight.w400,
              color: Colors.grey.shade600,
            ),
            Gap(5),
            Divider(),
            Gap(5),
            OrderSummary(
              san: true,
              text: 'Total:',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              price: 18.9,
              fontSize2: 17,
              fontWeight2: FontWeight.bold,
              color: Colors.black,
            ),

            Gap(5),
            OrderSummary(
              san: false,
              text: 'Estimated delivery time:',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              time: 30,
              fontSize2: 14,
              fontWeight2: FontWeight.bold,
              color: Colors.black,
            ),


    ],
  );
  }
}