import 'package:delivero_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class MySnackbare {

  static void showSnackbar(String title, String message) {
    Get.snackbar(
      title, 
      message,
      backgroundColor: ColorsApp.secondaryColor, 
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM, 
     // duration: Duration(seconds: 3), 
    );
  }
}

