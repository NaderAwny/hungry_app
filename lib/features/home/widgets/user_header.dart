// // user_header.dart
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/data/auth_model.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/shared/custom_text.dart';

class Userheader extends StatefulWidget {
  Userheader({Key? key}) : super(key: key);

  @override
  UserheaderState createState() => UserheaderState();
}

class UserheaderState extends State<Userheader> {
  AuthRepo authRepo = AuthRepo();
  UserModel? usermodel;

  Future<void> getdata() async {
    final user = await authRepo.getprofileData();
    setState(() {
      usermodel = user;
    });
  }

  Future<void> refreshUser() async {
    await getdata();
  }

  @override
  void initState() {
    super.initState();
    getdata();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/logo/hungry.png',
              color: AppColors.primaryColor,
              height: 35,
              fit: BoxFit.contain,
            ),
            Gap(5),
            CustomText(
              text: 'Hello ${usermodel?.name ?? "wait to name download"}',
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade500,
            ),
          ],
        ),
        Spacer(),
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primaryColor, width: 3),
          ),
          child: CircleAvatar(
            radius: 30,
            backgroundImage: usermodel?.image == null
                ? const AssetImage('assets/profile/profile.jpg')
                : NetworkImage('${usermodel?.image}') as ImageProvider,
            backgroundColor: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }
}
