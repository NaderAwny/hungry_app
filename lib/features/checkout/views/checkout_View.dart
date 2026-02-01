import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/data/auth_model.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';

import 'package:hungry/features/checkout/widget/order_Detalis.dart';

import 'package:hungry/shared/costom_Buttom.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:shimmer/shimmer.dart';

// ignore: must_be_immutable
class CheckoutView extends StatefulWidget {
  String totalprice;
  CheckoutView({required this.totalprice});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String selectedMethod = 'Cash';
  AuthRepo authRepo = AuthRepo();

  UserModel? usermodel;

  Future<void> getdata() async {
    final user = await authRepo.getprofileData();
    setState(() {
      usermodel = user;
    });
  }

  @override
  void initState() {
    super.initState();
    getdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              OrderDetalis(totalprice: widget.totalprice),
              Gap(50),
              CustomText(
                text: 'Payment methods',
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              Gap(15),

              /// cash
              ListTile(
                onTap: () {
                  setState(() {
                    selectedMethod = 'Cash';
                  });
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(14),
                ),
                tileColor: Color(0xff3C2F2F),
                minTileHeight: 60,
                leading: Image.asset('assets/doller/dollar.png', width: 50),
                title: CustomText(
                  text: 'Cash on Delivery',
                  color: Colors.white,
                  fontSize: 14,
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: 'Cash',
                  // ignore: deprecated_member_use
                  groupValue: selectedMethod,
                  // ignore: deprecated_member_use
                  onChanged: (v) {
                    setState(() {
                      selectedMethod = v!;
                    });
                  },
                ),
              ),

              Gap(10),
              //visa
              usermodel?.visa == null
                  ? SizedBox(
                      width: 200.0,
                      height: 100.0,
                      child: Shimmer.fromColors(
                        baseColor: Colors.red,
                        highlightColor: Colors.yellow,
                        child: Center(
                          child: Text(
                            'Visa',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 40.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    )
                  : ListTile(
                      onTap: () {
                        setState(() {
                          selectedMethod = 'visa';
                        });
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(14),
                      ),
                      tileColor: Colors.blue.shade900,
                      minTileHeight: 60,
                      leading: Image.asset(
                        'assets/visa/visawhite.png',
                        width: 50,
                      ),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: 'Debit card',
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),

                          CustomText(
                            // ignore: dead_code
                            text: '${usermodel?.visa ?? '**** **** **** ****'}',
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),

                      trailing: Radio<String>(
                        activeColor: Colors.white,
                        value: 'visa',
                        // ignore: deprecated_member_use
                        groupValue: selectedMethod,
                        // ignore: deprecated_member_use
                        onChanged: (v) {
                          setState(() {
                            selectedMethod = v!;
                          });
                        },
                      ),
                    ),
              Gap(5),
              Row(
                children: [
                  Checkbox(
                    value: true,
                    onChanged: (v) {},
                    activeColor: Colors.red,
                  ),
                  CustomText(
                    text: 'Save card details for future payments',
                    color: Colors.grey.shade400,
                    fontSize: 12,
                  ),
                ],
              ),
              Gap(250),
            ],
          ),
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
                children: [
                  const CustomText(
                    text: 'Total',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  //  Gap(5),
                  CustomText(
                    text: ((double.parse(widget.totalprice) + 3.5 + 40)
                        .toStringAsFixed(2)),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),

              // زرار Checkout
              CostomButtom(
                butoomName: 'Pay Now',
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Dialog(
                        backgroundColor: Colors.transparent,

                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 200,
                          ),
                          child: Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 15,
                                  offset: const Offset(0, -5), // ظل خفيف من فوق
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  backgroundColor: AppColors.primaryColor,
                                  radius: 40,
                                  child: Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 40,
                                  ),
                                ),

                                Gap(10),

                                CustomText(
                                  text: 'Success !',
                                  color: AppColors.primaryColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                ),
                                Gap(5),
                                CustomText(
                                  text:
                                      'Your payment was successful\nA receipt for this purchase has\n been sent to your email',
                                  color: Color(0xffBCBBBB),
                                ),
                                Gap(40),
                                CostomButtom(
                                  hight: 50,
                                  weight: 200,
                                  color: AppColors.primaryColor,

                                  butoomName: 'Go Back',
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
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
