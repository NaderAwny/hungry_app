import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/view/login_view.dart';
import 'package:hungry/features/auth/widget/custom_Snackpar.dart';
import 'package:hungry/features/auth/widget/custom_buttom.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_text_filed.dart';

class SignUpView extends StatefulWidget {
  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final TextEditingController namelcontroller = TextEditingController();

  final TextEditingController _emailcontroller = TextEditingController();

  final TextEditingController _paswwordcontroller = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  bool isloading = false;
  AuthRepo authrepo = AuthRepo();
  Future<void> register() async {
    if (_formkey.currentState!.validate()) {
      setState(() {
        isloading = true;
      });

      try {
        await authrepo.register(
          namelcontroller.text.trim(),
          _emailcontroller.text.trim(),
          _paswwordcontroller.text.trim(),
        );

        setState(() {
          isloading = false;
        });
      } catch (e) {
        setState(() {
          isloading = false;
        });
        String errorMsg = "Unhandled error during login";

        if (e is ApiError) {
          errorMsg = e.message; // ✅ خُد الرسالة من داخل ApiError
        } else {
          errorMsg = e.toString();
        }

        ScaffoldMessenger.of(context).showSnackBar(customsnack(errorMsg));
      }
    }
  }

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
                          isloading
                              ? CupertinoActivityIndicator(color: Colors.white)
                              : CustomButtom(
                                  text: 'Sign up',
                                  colorstext: Colors.white,
                                  function: () => register(),
                                ),
                          Gap(12),
                          CustomButtom(
                            color: Colors.white,
                            colorstext: AppColors.primaryColor,
                            text: 'Go To Login ?',
                            function: () {
                              Navigator.pushReplacement(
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
