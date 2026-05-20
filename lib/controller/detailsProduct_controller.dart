import 'dart:convert';
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/model/products_model.dart';
import 'package:delivero_app/view/widget/my_snackbare.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class DetailsproductController extends GetxController {
  final int productId;
  RxInt quantity = 0.obs;

  DetailsproductController(this.productId);

  var productData = {}.obs; 
 
  var isLoading = true.obs; 

  @override
  void onInit() {
    super.onInit();
    fetchProductDetails();
  }

  Future<void> fetchProductDetails() async {
    String apiUrl = "${baseUrl}products/$productId";

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("access_token");

      if (token == null) {
        throw Exception("Token is null");
      }

      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
         final data = jsonDecode(response.body);
  productData.value = data;
        quantity.value = data['quantity'] ?? 0; 
      } else {
       MySnackbare.showSnackbar("failed", "");
      }
    } catch (e) {
      Get.snackbar("خطأ", "حدث خطأ أثناء تحميل المنتج: $e");
    } finally {
      isLoading.value = false; 
    }
  }
}
