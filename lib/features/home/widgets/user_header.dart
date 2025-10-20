import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class Userheader   extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return     Row(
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
                            text: 'Hello, Man',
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
                          border: Border.all(color: AppColors.primaryColor,width: 3)
                        ),
                        child: CircleAvatar(radius: 30,
                                             backgroundImage: AssetImage('assets/profile/profile.jpg'),
                        
                        backgroundColor: AppColors.primaryColor,
                        
                        
                        ),
                      ),
                    ],
                  );
  }
}