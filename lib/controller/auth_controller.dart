import 'dart:convert';

import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/view/lottie/showDoneDialog.dart';
import 'package:delivero_app/view/screen/home.dart';
import 'package:delivero_app/view/widget/curved_navigation_bar.dart';
import 'package:delivero_app/view/widget/error_bottomsheet.dart';
import 'package:delivero_app/view/widget/my_snackbare.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class AuthController extends GetxController{
 final phone =TextEditingController();
 final password =TextEditingController();
}
class login_Services  {
  bool loginSuccess = true;
  AuthController l =Get.find<AuthController>( );
  Future<void> login(BuildContext context)async{
var response=await http.post(Uri.parse("${baseUrl}login"),
 body: {
  "phone":l.phone.text,
 "password":l.password.text,
}
 
);
if(response.statusCode==200){
var js=jsonDecode(response.body);
String token=js["access_token"];
SharedPreferences prefs = await SharedPreferences.getInstance();
await prefs.setString("access_token", token);
print("the token is ${token}");

//MySnackbare.showSnackbar("success", "welcome to our app");



    if (loginSuccess) {
     
      showDoneDialig(context);

      
     
Future.delayed(Duration(seconds: 5),(){
  Get.back();
  Get.to(()=>CurvedNavigationBarPage());
});
}

  }
  else{ print("story");

  ErrorBottomSheet.showErrorBottomSheet(title:  "Log in Failed", message:  "Invalid phone number or password.\nPlease try again.");
}
}}