import 'package:delivero_app/controller/CurvedNavigation_Bar_controller.dart';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/view/screen/favorite.dart';
import 'package:delivero_app/view/screen/home.dart';
import 'package:delivero_app/view/screen/myOrder.dart';
import 'package:delivero_app/view/screen/storesScreen.dart';
import 'package:delivero_app/view/screen/profile.dart';
import 'package:delivero_app/view/screen/search.dart';
import 'package:delivero_app/view/screen/setting.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:ionicons/ionicons.dart';

class CurvedNavigationBarPage extends StatelessWidget {
  CurvedNavigationBarPage({super.key});
final items=<Widget>[
    Icon(Icons.home,size: 30,color: ColorsApp.backgroundcolor,),
    Icon(Ionicons.receipt,size: 30,color: ColorsApp.backgroundcolor,),
    Icon(Icons.favorite,size: 30,color: ColorsApp.backgroundcolor),
    Icon(Icons.settings,size: 30,color: ColorsApp.backgroundcolor),
    Icon(Icons.person,size: 30,color: ColorsApp.backgroundcolor),
  ];
   final pages=[
      Home(),
     
    
      OrdersScreen(),
      Favorite(),
      Setting(),
     EditProfilePage()
      
      
    ];

CurvedNavigationBarcontroller C=Get.put(CurvedNavigationBarcontroller());

  
  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
    
     body:Obx(()=> IndexedStack(
      children:pages,
      index: C.selectedIndex.value,
      )),
 bottomNavigationBar:CurvedNavigationBar(
  animationCurve: Curves.ease,
    items: items,
height: 60,
onTap: (value) {
  C.ChangeIndex(value);
},
backgroundColor:Colors.transparent,
color: ColorsApp.MainColor,
 )
    );
  }
}
//bouncIn:dance before curve
