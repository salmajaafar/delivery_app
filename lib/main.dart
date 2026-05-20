import 'package:delivero_app/controller/themecontroller.dart';
import 'package:delivero_app/core/class/themes.dart';

import 'package:delivero_app/core/services/storage_services.dart';
import 'package:delivero_app/firebase_options.dart';
import 'package:delivero_app/view/lottie/lottieScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  Get.put(ThemeController());

  runApp(
    ScreenUtilInit(
      designSize: ScreenUtil.defaultSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MyApp(),
    ),
  );
}




class MyApp extends StatelessWidget {
  MyApp({super.key});
  

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // darkTheme: ThemeData.dark(),
      theme: Themes.customLightTheme,
      // scaffoldBackgroundColor: ColorsApp.backgroundcolor
      // darkTheme: ThemeData.dark(),
      home: Scaffold(body: Lottiescreen()

          //
          //CurvedNavigationBarPage()
          ),
    );
  }
}
    //0985236741