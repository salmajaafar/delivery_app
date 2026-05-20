import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/model/products_model.dart';
import 'package:delivero_app/model/store_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class IsTrendController extends GetxController {
  
   var isLoading = true.obs;
IsTrendController();
  var productstrendy = <Product>[].obs;
  String? token;

  @override
  void onInit() {
    super.onInit();
    fetchTrendyproducts(); 
  }
  

  
  Future<void> fetchTrendyproducts() async {
    print("Fetching trendy products...");
     SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString("access_token");
    try {
       isLoading(true);
      if (token == null) {
        throw Exception("Token is null");
      }
      print("okk");

      final response = await http.get(
        Uri.parse('${baseUrl}Trendproducts'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
print("///////");
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final List<dynamic> jsonResponse = json.decode(response.body);
        productstrendy.value = jsonResponse.map((producttrendy) => Product.fromJson(producttrendy)).toList();
        
      } else {
        throw Exception('Failed to load stores: ${response.statusCode}');
      }
     
    } catch (e) {
       
      print("Error: $e");
      Get.snackbar("Error", "Failed to load stores: $e");
    }finally {
      isLoading(false); 
    }
  }
}
