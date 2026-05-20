import 'package:delivero_app/core/constant/imageconstant.dart';
import 'package:delivero_app/core/services/firebase_google_sign%20in.dart';
import 'package:delivero_app/view/screen/authentication.dart';
import 'package:delivero_app/view/screen/register.dart';
import 'package:delivero_app/view/widget/image_Container.dart';
import 'package:delivero_app/view/widget/custom_button.dart';
import 'package:delivero_app/view/widget/logo/logo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ionicons/ionicons.dart';

class LogInBody extends StatelessWidget {
  const LogInBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(children: [
      SizedBox(
        height: 100.h,
      ),
      ImageContainer(imageUrl: Imageconstant.d_logo),
      SizedBox(
        height: 1.h,
      ),
      Logo(),
      SizedBox(
        height: 70.h,
      ),
      CustomButton(
        text: " Log in with google",
        onPressed: () async {
          try {
            UserCredential userCredential = await signInWithGoogle();
            print("User signed in: ${userCredential.user?.email}");
          } catch (e) {
            print("Error signing in: $e");
          }
        },
        icon: (FontAwesomeIcons.google),
      ),
      // SizedBox(
      //   height: 20.h,
      // ),
      // CustomButton(
      //   text: " Log in with facebook",
      //   onPressed: () {},
      //   icon: (FontAwesomeIcons.facebook),
      // ),
      SizedBox(
        height: 20.h,
      ),
      CustomButton(
        text: "Use password and phone number",
        icon: (Ionicons.lock_closed_outline),
        onPressed: () {
          Get.to(() => Authentication());
        },
        // icon: Icons.g_mobiledata,
      ),
      SizedBox(
        height: 20.h,
      ),
      CustomButton(
        text: " Create an account",
        icon: (Ionicons.person_outline),
        onPressed: () {
          Get.to(() => Register());
        },
        //icon: Icons.g_mobiledata,
      ),
    ]));
  }
}
