import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/view/login_view.dart';
import 'package:hungry/features/auth/widget/custom_buttom.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_text_filed.dart';

class SignUpView extends StatelessWidget {
  final TextEditingController namelcontroller = TextEditingController();
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _paswwordcontroller = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formkey,

          child: Center(
            child: Column(
              children: [
                Gap(170),
                Column(
                  children: [
                    Gap(60),
                    Image.asset(
                      'assets/logo/hungry.png',
                      color: AppColors.primaryColor,
                      width: 270,
                      //  height: 70,
                      fit: BoxFit.contain,
                    ),

                    CustomText(
                      text: 'Welcome to our Food App ',
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
                Gap(100),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(30),

                        topLeft: Radius.circular(30),
                      ),
                      color: AppColors.primaryColor,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          //    Gap(30),
                          CustomTextFiled(
                            ispassword: false,

                            hintText: 'Name',
                            controller: namelcontroller,
                          ),
                          Gap(15),

                          CustomTextFiled(
                            ispassword: false,

                            hintText: 'Email Address',
                            controller: _emailcontroller,
                          ),
                          Gap(15),
                          CustomTextFiled(
                            ispassword: true,

                            hintText: 'password',
                            controller: _paswwordcontroller,
                          ),

                          Gap(20),
                          CustomButtom(
                            text: 'Sign up',
                            colorstext: Colors.white,
                            function: () {
                              if (_formkey.currentState!.validate())
                                print('sucfful register');
                            },
                          ),
                          Gap(12),
                          CustomButtom(
                            color: Colors.white,
                            colorstext: AppColors.primaryColor,
                            text: 'Go To Login ?',
                            function: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginView(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
