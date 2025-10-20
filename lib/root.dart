import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/view/profil_view.dart';
import 'package:hungry/features/cart/views/cart_views.dart';
import 'package:hungry/features/home/views/home_views.dart';
import 'package:hungry/features/orderHistory/views/order_views.dart';
import 'package:hungry/shared/costom_Buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class root extends StatefulWidget {
  @override

  State<root> createState() => _rootState();
}

class _rootState extends State<root> {
late  PageController controller ;
   late List<Widget> screens ;
   int curentIndex=0;
   @override
  void initState() {
    super.initState();
   screens= [HomeViews(), CartViews(), Orderviews(), ProfilView()];
   controller=PageController(initialPage: curentIndex);
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(controller: controller, children: screens),
      bottomNavigationBar: Container(
padding: EdgeInsetsDirectional.all(10),
decoration: BoxDecoration(color: AppColors.primaryColor,

borderRadius: BorderRadius.only(
topLeft: Radius.circular(30),
topRight: Radius.circular(30),


),
boxShadow:[ BoxShadow(color:Colors.black26,blurRadius: 10)],
),

        child: BottomNavigationBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey.shade500.withOpacity(0.7),
          currentIndex: curentIndex,
          onTap: (index) {
            setState(() {
              curentIndex=index;
            });
            controller.jumpToPage(curentIndex);
          },
          
          items: [
        BottomNavigationBarItem(icon:Icon(CupertinoIcons.home), label: 'home'),
        BottomNavigationBarItem(icon:Icon(CupertinoIcons.cart),label: 'Cart' ),
        BottomNavigationBarItem(icon:Icon(Icons.local_restaurant_sharp),label: 'Order history' ),
        BottomNavigationBarItem(icon:Icon(CupertinoIcons.profile_circled),label: 'Profile' ),
        ]
        
        ),
      ),
  
  
 
    );
  }
}
