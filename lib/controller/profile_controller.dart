// import 'dart:convert';
// import 'package:delivero_app/core/constant/colors.dart';
// import 'package:delivero_app/core/services/api.dart';
// import 'package:delivero_app/view/widget/logo/logo.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// class ProfileController extends GetxController {
//   var name = ''.obs;
//   var phone = ''.obs;
//   var address = ''.obs;
//   var image = ''.obs;
//   var password = "".obs;
//   var password_confirmation = "".obs;
//   String? token;

//   // TextEditingControllers
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController addressController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController password_confirmcontroller =
//       TextEditingController();

//   @override
//   void onInit() {
//     super.onInit();
//     fetchProfileData();
//   }

//   void updateProfileData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     token = prefs.getString("access_token");
//     try {
//       if (token == null) {
//         throw Exception("Token is null");
//       }

//       var response = await http.post(
//         Uri.parse('${baseUrl}updateProfile'),
//         headers: {'Authorization': 'Bearer $token'},
//         body: {
//           'name': name.value,
//           'phone': phone.value,
//           'address': address.value,
//           'password': password.value,
//           'password_confirmation': password_confirmation.value,
//         },
//       );

//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         print(data['message']);
//         Get.snackbar('Success', 'Profile updated successfully');
//       } else {
//         print('Failed to update profile');
//         Get.snackbar('Error', 'Profile update failed');
//       }
//     } catch (e) {
//       print('Error updating profile: $e');
//     }
//   }

//   void fetchProfileData() async {
//     try {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       token = prefs.getString("access_token");

//       if (token == null) {
//         throw Exception("Token is null");
//       }
//       var response = await http.get(
//         Uri.parse('${baseUrl}user'),
//         headers: {'Authorization': 'Bearer $token'},
//       );
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);

//         // تحديث القيم
//         name.value = data['name'];
//         phone.value = data['phone'];
//         address.value = data['address'];
//         image.value = data['image'];

//         // تحديث المتحكمات مباشرة بعد جلب البيانات
//         nameController.text = name.value;
//         phoneController.text = phone.value;
//         addressController.text = address.value;

//         print('Profile data fetched successfully');
//       } else {
//         print('Failed to fetch profile data');
//         Get.snackbar('Error', 'Failed to fetch profile data');
//       }
//     } catch (e) {
//       print('Error fetching profile data: $e');
//     }
//   }
// }
import 'dart:convert';

import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/view/widget/my_snackbare.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'dart:io';
class ProfileController extends GetxController {
  var name = "".obs;
  var phone = "".obs;
  var address = "".obs;
  var password = "".obs;
  var password_confirmation = "".obs;
  var imageUrl = "".obs;  
  var profileImage = Rx<File?>(null); 
  final ImagePicker _picker = ImagePicker();
  String? token;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController password_confirmcontroller = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchProfileData();
  }

 
  void pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      profileImage.value = File(pickedFile.path);
    }
  }

  
  void fetchProfileData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      token = prefs.getString("access_token");

      if (token == null) throw Exception("Token is null");

      var response = await http.get(
        Uri.parse("${baseUrl}user"),
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        name.value = data['name'];
        phone.value = data['phone'];
        address.value = data['address'];
        imageUrl.value = data['image']; 

        nameController.text = name.value;
        phoneController.text = phone.value;
        addressController.text = address.value;
      } else {
        MySnackbare.showSnackbar("Error", "Failed to fetch profile data");
      }
    } catch (e) {
      print('Error fetching profile data: $e');
    }
  }

  
  void updateProfileData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString("access_token");

    try {
      if (token == null) throw Exception("Token is null");

      var request = http.MultipartRequest('POST', Uri.parse('${baseUrl}updateProfile'))
        ..headers['Authorization'] = 'Bearer $token'
        ..fields['name'] = name.value
        ..fields['phone'] = phone.value
        ..fields['address'] = address.value
        ..fields['password'] = password.value
        ..fields['password_confirmation'] = password_confirmation.value;

      // إذا كان المستخدم قد اختار صورة جديدة، يتم إرسالها
      if (profileImage.value != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image', profileImage.value!.path),
        );
      }

      var response = await request.send();
      var responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        print(responseData);
        MySnackbare.showSnackbar('Success', 'Profile updated successfully');
        fetchProfileData(); // تحديث البيانات بعد الحفظ
      } else {
        print('Failed to update profile');
        MySnackbare.showSnackbar('Error', 'Profile update failed');
      }
    } catch (e) {
      print('Error updating profile: $e');
    }
  }
}
