import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_model.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/view/signup_view.dart';
import 'package:hungry/features/auth/widget/custom_Snackpar.dart';
import 'package:hungry/features/auth/widget/custom_buttom.dart';
import 'package:hungry/root.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_text_filed.dart';

class LoginView extends StatefulWidget {
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool isLoading = false;

  void initState() {
    super.initState();
    _emailcontroller.text = "naderman@gmail.com";
    _passwordcontroller.text = "naderman@gmail.com";
  }

  AuthRepo authRepo = AuthRepo();
  Future<void> login() async {
    if (_formkey.currentState!.validate()) {
      setState(() => isLoading = true);
      try {
        final user = await authRepo.login(
          _emailcontroller.text.trim(),
          _passwordcontroller.text.trim(),
        );
        print("user:$user");
        if (user != null) {
          if (!mounted) return;

          // ignore: use_build_context_synchronously
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(CupertinoIcons.info, color: Colors.white, size: 20),
                  Gap(10),

                  Text(" login Succfully"),
                ],
              ),
              backgroundColor: Colors.green.shade700,
              behavior: SnackBarBehavior.floating,
              clipBehavior: Clip.none,
            ),
          );

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (c) => Root()),
          );
        }

        setState(() => isLoading = false);
      } catch (e) {
        setState(() => isLoading = false);
        String errorMsg = 'unhandled error in login';
        if (e is ApiError) {
          errorMsg = e.message;
        }

        ScaffoldMessenger.of(context).showSnackBar(customsnack(errorMsg));
      }
    }
  }

  Widget build(BuildContext context) {
    return GestureDetector(
      //   onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        //  backgroundColor: AppColors.primaryColor,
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

                              hintText: 'Email Address',
                              controller: _emailcontroller,
                            ),
                            Gap(15),
                            CustomTextFiled(
                              ispassword: true,

                              hintText: 'password',
                              controller: _passwordcontroller,
                            ),

                            Gap(20),
                            isLoading
                                ? CupertinoActivityIndicator(
                                    color: Colors.white,
                                  )
                                : CustomButtom(
                                    text: 'Login',
                                    colorstext: Colors.white,
                                    function: login,
                                  ),
                            Gap(12),
                            CustomButtom(
                              color: Colors.white,
                              colorstext: AppColors.primaryColor,
                              text: 'Create Account ?',
                              function: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SignUpView(),
                                  ),
                                );
                              },
                            ),
                            Gap(10),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Root(),
                                  ),
                                );
                              },

                              child: Text(
                                "Containo as guest ?",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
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
      ),
    );
  }
}
