import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/widget/textfiledprofile.dart';
import 'package:hungry/shared/custom_text.dart';

class ProfilView extends StatefulWidget {
  @override
  State<ProfilView> createState() => _ProfilViewState();
}

class _ProfilViewState extends State<ProfilView> {
  final TextEditingController _namecontroller = TextEditingController();

  final TextEditingController _emailcontroller = TextEditingController();

  final TextEditingController _addresscontroller = TextEditingController();

  @override
  void initState() {
    _namecontroller.text = 'nader';
    _emailcontroller.text = 'Knuckles@gmail.com';
    _addresscontroller.text = '55Dubai, UAE';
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
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 40),
            child: Column(
              children: [
                Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: AssetImage('assets/profile/profile.jpg'),
                      fit: BoxFit.cover,
                    ),
                    color: Colors.grey.shade300,
                    border: Border.all(width: 5, color: Colors.white),
                  ),
                ),
                Gap(30),
                Textfiledprofile(controller: _namecontroller, labeltext: 'Name'),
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
        
                ListTile(
                  onTap: () {},
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(14),
                  ),
                  tileColor: Color(0xffF3F4F6),
                  minTileHeight: 60,
                  leading: Image.asset('assets/visa/visa.png', width: 50),
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: 'Debit card',
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
        
                      CustomText(
                        text: '3566 **** **** 0505',
                        color: Color(0xff808080),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
        
                  trailing: Text('Deafult',style: TextStyle(fontWeight: FontWeight.w700,fontSize: 12))
                ),
              ],
            ),
          ),
        ),
      ),
      bottomSheet: Container(
height: 95,
decoration: BoxDecoration(color: Colors.white,




),
child:Padding(
  padding: const EdgeInsets.all(8.0),
  child: Row(
    children: [
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 28,vertical: 18),
          decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(16)
        
          ),
          child: Row(
          
          children: [
          
          CustomText(text: 'Edit Profile',color: Colors.white,fontSize: 12,fontWeight: FontWeight.w700,),
          Gap(5),
          Icon(CupertinoIcons.pencil,color: Colors.white,)
          
          ],
          
          ),
        ),
      ),
  
  Spacer(),
   Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 28,vertical: 18),
          decoration: BoxDecoration(
        color: Colors.white,
         border: Border.all(width: 1, color: AppColors.primaryColor) ,
        borderRadius: BorderRadius.circular(16)
        
          ),
          child: Row(
          
          children: [
          
          CustomText(text: 'Log out',color: AppColors.primaryColor,fontSize: 14,fontWeight: FontWeight.w700,),
          Gap(5),
          Icon(Icons.logout,color:AppColors.primaryColor ,)
          
          ],
          
          ),
        ),
      ),
  
    ],
  ),
) ,



      ),
    );
  }
}
