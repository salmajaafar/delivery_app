import 'dart:convert';
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/view/screen/log_in.dart';
import 'package:delivero_app/view/widget/error_bottomsheet.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LogOutController extends GetxController {
  Future<void> logOut() async {
    try {
      
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');

      if (token == null) {
        throw Exception("Token is null");
      }

      var response = await http.post(
        Uri.parse("${baseUrl}logout"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        var js = jsonDecode(response.body);

       
        await prefs.remove('access_token');
       prefs!.clear();
print("success");
        Get.offAll(() => logIn());
      } else {
        ErrorBottomSheet.showErrorBottomSheet(
          title: "Log out Failed",
          message: "Please try again.",
        );
      }
    } catch (e) {
      print("Error during logout: $e");
      ErrorBottomSheet.showErrorBottomSheet(
        title: "Error",
        message: e.toString(),
      );
    }
  }
}
