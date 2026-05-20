// import 'dart:convert';
// import 'package:delivero_app/core/constant/colors.dart';
// import 'package:delivero_app/core/services/api.dart';
// import 'package:delivero_app/view/screen/home.dart';
// import 'package:delivero_app/view/widget/curved_navigation_bar.dart';
// import 'package:delivero_app/view/widget/error_bottomsheet.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// class addProductController extends GetxController {
//   var name = TextEditingController();
//   var description = TextEditingController();
//   var quantity = TextEditingController();
//   var price = TextEditingController();
//   var store_id = TextEditingController();
//   var image = TextEditingController();
// }

// class addProductServices {
//   final addProductController P = Get.find<addProductController>(); 
// String? token;
//   Future<void> signUp() async {
//     try {
//       var url = Uri.parse("${baseUrl}register");
//       var response = await http.post(
//         url,
//         body: {
//           "name": P.name.text,
//           "lastname": P.description.text,
//           "quantity": P.quantity.text,
//           "price": P.price.text,
//           "store_id": P.store_id.text,
//           "image": P.image.text,
//         },headers: {
//           "Accept":"application/json",
//          'Authorization': 'Bearer $token'
//         }
//       );

//       print("Request Sent...");

//       if (response.statusCode == 201) {
//         var jsonData = jsonDecode(response.body);
//         print("User Registered Successfully: ${jsonData["id"]}");
//          Get.to(()=>CurvedNavigationBarPage());
//         Get.snackbar("success", "welcome to our app",backgroundColor:ColorsApp.secondaryColor, colorText: Colors.white);
//       } else {
//         print("Sign Up Failed!");

//         var errorMessage = "Something went wrong. Please try again.";
//         try {
//           var errorData = jsonDecode(response.body);
//           if (errorData["message"] != null) {
//             errorMessage = errorData["message"];
//           }
//         } catch (e) {
//           print("Error parsing response: $e");
//         }

//         ErrorBottomSheet.showErrorBottomSheet(title:  "Log in Failed", message:  "Invalid phone number or password.\nPlease try again.");
//       }
//     } catch (e) {
//       print("Error: $e");

//     ErrorBottomSheet.showErrorBottomSheet(title:  "Connection Error", message:
//         "Unable to connect to the server. Please check your internet connection.",);
//     }
//   }
// }
