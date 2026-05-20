import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/model/store_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StoreController extends GetxController {

  var stores = <Store>[].obs;
  String? token;

  @override
  void onInit() {
    super.onInit();
    loadTokenAndFetchStores(); 
  }

  Future<void> loadTokenAndFetchStores() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString("access_token");
    fetchStores(); 
  }

  Future<void> fetchStores() async {
    try {
      if (token == null) {
        throw Exception("Token is null");
      }

      final response = await http.get(
        Uri.parse('${baseUrl}stores'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final List<dynamic> jsonResponse = json.decode(response.body);
        stores.value = jsonResponse.map((store) => Store.fromJson(store)).toList();
        
      } else {
        throw Exception('Failed to load stores: ${response.statusCode}');
      }
    } catch (e) {
      print("Error: $e");
      Get.snackbar("Error", "Failed to load stores: $e");
    }
  }
}
