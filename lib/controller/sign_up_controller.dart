// import 'dart:convert';
// import 'package:delivero_app/core/constant/colors.dart';
// import 'package:delivero_app/core/services/api.dart';
// import 'package:delivero_app/view/widget/curved_navigation_bar.dart';
// import 'package:delivero_app/view/widget/error_bottomsheet.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// class SignUpController extends GetxController {
//   var name = TextEditingController();
//   var lastname = TextEditingController();
//   var phone = TextEditingController();
//   var password = TextEditingController();
//   var passwordConfirmation = TextEditingController();
//   var address = TextEditingController();

//   Future<void> signUp() async {
//     try {
//       // ✅ تحقق من أن الحقول ممتلئة
//       if (name.text.isEmpty ||
//           lastname.text.isEmpty ||
//           phone.text.isEmpty ||
//           password.text.isEmpty ||
//           passwordConfirmation.text.isEmpty ||
//           address.text.isEmpty) {
//         ErrorBottomSheet.showErrorBottomSheet(
//           title: "Missing Fields",
//           message: "Please fill all the fields.",
//         );
//         return;
//       }

//       // ✅ تحقق من تطابق كلمتي المرور
//       if (password.text != passwordConfirmation.text) {
//         ErrorBottomSheet.showErrorBottomSheet(
//           title: "Password Mismatch",
//           message: "Passwords do not match.",
//         );
//         return;
//       }

//       print("Sending data:");
//       print("Name: ${name.text}");
//       print("Lastname: ${lastname.text}");
//       print("Phone: ${phone.text}");
//       print("Password: ${password.text}");
//       print("Confirm: ${passwordConfirmation.text}");
//       print("Address: ${address.text}");

//       var url = Uri.parse("${baseUrl}register");

//       var response = await http.post(
//         url,
//         headers: {
//           "Content-Type": "application/json",
//           "Accept": "application/json",
//         },
//         body: jsonEncode({
//           "name": name.text,
//           "lastname": lastname.text,
//           "phone": phone.text,
//           "password": password.text,
//           "password_confirmation": passwordConfirmation.text,
//           "address": address.text.trim(),
//         }),
//       );

//       print("Request Sent...");
//       print("Response status: ${response.statusCode}");
//       print("Response body: ${response.body}");

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         var jsonData = jsonDecode(response.body);
//         print("User Registered Successfully: ${jsonData["id"]}");
//         print("name: '${name.text}'");
//         print("lastname: '${lastname.text}'");
//         print("phone: '${phone.text}'");
//         print("password: '${password.text}'");
//         print("password_confirmation: '${passwordConfirmation.text}'");
//         print("address: '${address.text}'");

//         Get.to(() => CurvedNavigationBarPage());

//         Get.snackbar(
//           "Success",
//           "Welcome to our app",
//           backgroundColor: ColorsApp.secondaryColor,
//           colorText: Colors.white,
//         );
//       } else {
//         var errorMessage = "Something went wrong. Please try again.";
//         try {
//           var errorData = jsonDecode(response.body);
//           if (errorData["message"] != null) {
//             errorMessage = errorData["message"];
//           }
//         } catch (e) {
//           print("Error parsing response: $e");
//         }

//         ErrorBottomSheet.showErrorBottomSheet(
//           title: "Sign Up Failed",
//           message: errorMessage,
//         );
//       }
//     } catch (e) {
//       print("Error: $e");

//       ErrorBottomSheet.showErrorBottomSheet(
//         title: "Connection Error",
//         message:
//             "Unable to connect to the server. Please check your internet connection.",
//       );
//     }
//   }
// }
import 'dart:convert';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/view/screen/home.dart';
import 'package:delivero_app/view/widget/curved_navigation_bar.dart';
import 'package:delivero_app/view/widget/error_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class SignUpController extends GetxController {
  var name = TextEditingController();
  var lastname = TextEditingController();
  var phone = TextEditingController();
  var password = TextEditingController();
  var passwordConfirmation = TextEditingController();
  var address = TextEditingController();
  // final SignUpController c = Get.find<SignUpController>();

  Future<void> signUp() async {
  try {
    var url = Uri.parse("${baseUrl}register");

    var response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({
        "name": name.text,
        "lastname": lastname.text,
        "phone": phone.text,
        "password": password.text,
        "password_confirmation": passwordConfirmation.text,
        "address": address.text,
      }),
    );

    print("Request Sent...");
    print("Response status: ${response.statusCode}");
    print("Response body: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      var jsonData = jsonDecode(response.body);

      print("User Registered Successfully: ${jsonData["id"]}");
      Get.to(() => CurvedNavigationBarPage());
      Get.snackbar("Success", "Welcome to our app",
          backgroundColor: ColorsApp.secondaryColor, colorText: Colors.white);
    } else {
      print("Sign Up Failed!");

      var errorMessage = "Something went wrong. Please try again.";
      try {
        var errorData = jsonDecode(response.body);
        if (errorData["message"] != null) {
          errorMessage = errorData["message"];
        }
      } catch (e) {
        print("Error parsing response: $e");
      }

      ErrorBottomSheet.showErrorBottomSheet(
        title: "Sign Up Failed",
        message: errorMessage,
      );
    }
  } catch (e) {
    print("Error: $e");

    ErrorBottomSheet.showErrorBottomSheet(
      title: "Connection Error",
      message: "Unable to connect to the server. Please check your internet connection.",
    );
  }
}
}