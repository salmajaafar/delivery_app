
import 'package:delivero_app/controller/log_out_controller.dart';
import 'package:delivero_app/controller/profile_controller.dart';

import 'package:delivero_app/controller/themecontroller.dart';
import 'package:delivero_app/core/class/themes.dart';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/view/screen/profile.dart';

import 'package:delivero_app/view/widget/forword_Icon.dart';
import 'package:delivero_app/view/widget/settingItem.dart';
import 'package:delivero_app/view/widget/settingSwitch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ionicons/ionicons.dart';

class Setting extends StatelessWidget {
 final ThemeController themeController = Get.find();
 final LogOutController logOutController=Get.put(LogOutController());
  final ProfileController T =Get.put(ProfileController());
 Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   leading: IconButton(
      //       onPressed: () {
      //        Get.back();
      //       }, icon: Icon(Icons.chevron_left_outlined)),
      //   leadingWidth: 100,
      //   backgroundColor: ColorsApp.backgroundcolor,
      // ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16,right: 8),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 40,
              ),
              Text(
                "Settings",
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 40,
              ),
              Text(
                "Account",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: double.infinity,
                child: Row(
                  children: [
                    SizedBox(
                      child: Image.asset("assets/images/avatar.PNG"),
                      height: 60,
                      width: 60,
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Text(
                      "my account",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    Spacer(),
                    forwoed_Icon(onTap: () {
                     Get.to(()=>EditProfilePage()) ;
                    },),
                    
                  ],
                ),
              ),
              const SizedBox(
                height: 40,
              ),
          
              Text(
                "Settings",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 20,
              ),
              Settingitem(bgcolor: Colors.orange.shade100,
              iconcolor: Color(0xfff26419),
              title: "language",
              value: "English",
              icon: Ionicons.earth, 
              onTap: () {  },
               
              ),
              const SizedBox(
                height: 10,
              ),
              Settingitem(bgcolor: Colors.blue.shade100,
              iconcolor: Color(0xff296eb4),
              title: "Notifications",
             // value: "English",
              icon: Ionicons.notifications, 
              onTap: () {  },
               
              ),
              const SizedBox(
                height: 10,
              ),
              
                 Obx(() => Settingswitch(
                bgcolor: Colors.purple.shade100,
                iconcolor: Colors.purple,
                title: "Dark mode",
                icon: Get.isDarkMode ?  Ionicons.sunny:Ionicons.moon ,
                onChanged: (bool) {
               themeController.toggleTheme();
               //  Get.changeTheme(Get.isDarkMode ? Themes.customDarkTheme : Themes.customLightTheme);
              // Get.isDarkMode? Get.changeTheme(Themes.customDarkTheme ): Get.changeTheme(Themes.customLightTheme);
                },
               value: themeController.isDarkMode.value,
              )),
          
          
              const SizedBox(
                height: 10,
              ),
              Settingitem(bgcolor: Colors.red.shade100,
              iconcolor: Color(0xffd90429),
              title: "Help",
            
              icon: Ionicons.nuclear, 
              onTap: () {  },
               
              ),
               const SizedBox(
                height: 10,
              ),
              Settingitem(bgcolor: Colors.grey.shade100,
              iconcolor: Colors.grey,
              title: "Log out",
            onTap: () {
              logOutController.logOut();
            },
              icon: Ionicons.log_out_outline
               
              ),
              
          
            ],
          ),
        ),
      ),
    );
  }

  
}


