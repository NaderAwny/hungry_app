import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_model.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/view/login_view.dart';
import 'package:hungry/features/auth/widget/custom_Snackpar.dart';
import 'package:hungry/features/auth/widget/textfiledprofile.dart';
import 'package:hungry/shared/costom_Buttom.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfilView extends StatefulWidget {
  @override
  State<ProfilView> createState() => _ProfilViewState();
}

class _ProfilViewState extends State<ProfilView> {
  final TextEditingController _namecontroller = TextEditingController();

  final TextEditingController _emailcontroller = TextEditingController();

  final TextEditingController _addresscontroller = TextEditingController();

  TextEditingController _visacontroller = TextEditingController();
  AuthRepo authRepo = AuthRepo();
  UserModel? userModel;
  String? selectimage;
  bool isLoading = false;
  bool isGuest = false;

  Future<void> autologin() async {
    final user = await authRepo.Autologin();
    setState(() {
      isGuest = authRepo.isGuest;
    });

    if (user != null) {
      setState(() {
        userModel = user;
      });
    }
  }

  // get data profile
  Future<void> profile() async {
    try {
      final user = await authRepo.getprofileData();

      setState(() {
        userModel = user;
      });
    } catch (e) {
      String mesg = " the Error is proile";

      if (e is ApiError) {
        mesg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(customsnack(mesg));
    }
  }

  // ubdatprofile
  //Updateprofile
  Future<void> updateprofile() async {
    setState(() {
      isLoading = true;
    });
    try {
      final user = await authRepo.Updateprofile(
        name: _namecontroller.text.trim(),
        email: _emailcontroller.text.trim(),
        address: _addresscontroller.text.trim(),
        Visa: _visacontroller.text.trim(),
        pathimage: selectimage,
      );
      setState(() {
        userModel = user;
      });

      setState(() {
        isLoading = false;
      });
      await profile();
    } catch (e) {
      String mesg = " the Error is proile";

      if (e is ApiError) {
        mesg = e.message;
        print(mesg);
      }
      ScaffoldMessenger.of(context).showSnackBar(customsnack(mesg));
      setState(() {
        isLoading = false;
      });
    }
  }

  //image picker
  Future<void> image() async {
    final iamge = await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {
      if (iamge != null) {
        selectimage = iamge.path;
        print(selectimage);
      }
    });
  }

  Future<void> logout() async {
    try {
      await authRepo.logout();

      // ignore: use_build_context_synchronously
      await ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(CupertinoIcons.info, color: Colors.white, size: 20),
              Gap(10),

              Text(" logout Succfully"),
            ],
          ),
          backgroundColor: Colors.green.shade700,
          behavior: SnackBarBehavior.floating,
          clipBehavior: Clip.none,
        ),
      );

      await Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginView()),
      );
    } catch (e) {
      String mesg2 = " the Error is logout proile";

      if (e is ApiError) {
        mesg2 = e.message;
        print(mesg2);
      }
    }
  }

  @override
  void initState() {
    autologin();
    profile().then((v) {
      print("name  ${userModel?.name}");
      print("email${userModel?.email}");

      _namecontroller.text = userModel?.name ?? "nader";
      _emailcontroller.text = userModel?.email ?? 'Knuckles@gmail.com';
      _addresscontroller.text =
          userModel?.address ?? 'The address is not found??';
      _visacontroller.text =
          userModel?.visa ?? " Thee numer from Visa not Found ?";
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings, color: Colors.white, size: 27),
          ),
          IconButton(
            onPressed: () {
              profile();
            },
            icon: Icon(Icons.refresh, color: Colors.white, size: 27),
          ),
        ],
      ),
      body: !isGuest
          ? RefreshIndicator(
              onRefresh: () async {
                await profile();
              },
              child: Skeletonizer(
                enabled: userModel == null,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 40,
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 120,
                            width: 120,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey,
                              border: BoxBorder.all(
                                color: Colors.white,
                                width: 3,
                              ),
                            ),
                            child: selectimage != null
                                ? ClipOval(
                                    child: Image.file(
                                      File(selectimage!),
                                      fit: BoxFit.cover,
                                      width: 120,
                                      height: 120,
                                    ),
                                  )
                                : (userModel?.image != null &&
                                      userModel!.image!.isNotEmpty)
                                ? ClipOval(
                                    child: Image.network(
                                      userModel!.image!,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, err, build) =>
                                          Icon(Icons.person, size: 90),
                                    ),
                                  )
                                : Icon(Icons.person, size: 90),
                          ),

                          /*  decoration: BoxDecoration(
                        shape: BoxShape.circle,

                      image:
                DecorationImage(
                          image:
                          
                           FileImage(File(selectimage!.path)),
                          fit: BoxFit.cover,
                        ),

                        color: Colors.grey.shade300,
                        border: Border.all(width: 2, color: Colors.white),
                      ),
                    ),*/
                          Gap(20),

                          CostomButtom(
                            butoomName:
                                (selectimage != null ||
                                    (userModel?.image != null &&
                                        userModel!.image!.isNotEmpty))
                                ? "Change Image"
                                : "Upload Image",
                            onTap: () => image(),
                            hight: 40,
                            weight: 120,
                            color: Colors.green,
                            Radius: 12,
                          ),

                          Gap(20),
                          Textfiledprofile(
                            controller: _namecontroller,
                            labeltext: 'Name',
                          ),
                          Gap(25),
                          Textfiledprofile(
                            controller: _emailcontroller,
                            labeltext: 'Email',
                          ),
                          Gap(25),
                          Textfiledprofile(
                            controller: _addresscontroller,
                            labeltext: 'Addrees',
                          ),
                          Divider(),
                          Gap(20),
                          userModel?.visa == null
                              ? Textfiledprofile(
                                  controller: _visacontroller,
                                  labeltext: "Number From Visa",
                                )
                              : ListTile(
                                  onTap: () {},
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      14,
                                    ),
                                  ),
                                  tileColor: Color(0xffF3F4F6),
                                  minTileHeight: 60,
                                  leading: Image.asset(
                                    'assets/visa/visa.png',
                                    width: 50,
                                  ),
                                  title: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: 'Debit card',
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),

                                      CustomText(
                                        text:
                                            userModel?.visa ??
                                            '**** **** **** ****',
                                        color: Color(0xff808080),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ],
                                  ),

                                  trailing: Text(
                                    'Deafult',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),

                          Gap(200),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )
          : Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              width: double.infinity,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.lock_outline_rounded,
                    color: Colors.deepOrange,
                    size: 80,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Guest Mode Active 🔒",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "You are currently browsing as a Guest.\n"
                    "Please log in to access all features of the app!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 14,
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginView()),
                      );
                    },
                    icon: const Icon(Icons.login_rounded),
                    label: const Text(
                      "Go to Login",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

      bottomSheet: Container(
        height: 95,
        decoration: BoxDecoration(color: Colors.white),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 28, vertical: 18),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      isLoading
                          ? CupertinoActivityIndicator(color: Colors.white)
                          : GestureDetector(
                              onTap: () => updateprofile(),
                              child: CustomText(
                                text: 'Edit Profile',
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                      Gap(5),
                      Icon(CupertinoIcons.pencil, color: Colors.white),
                    ],
                  ),
                ),
              ),

              Spacer(),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 28, vertical: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(width: 1, color: AppColors.primaryColor),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => logout(),
                        child: Container(
                          child: CustomText(
                            text: 'Log out',
                            color: AppColors.primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Gap(5),
                      Icon(Icons.logout, color: AppColors.primaryColor),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
