// import 'package:delivero_app/core/services/product_service.dart';
// import 'package:get/get.dart';
// import '../model/products_model.dart';


// class ProductController extends GetxController {
//   var isLoading = true.obs;
//   var productList = <Product>[].obs;

//   void fetchProducts(int storeId) async {
//     try {
//       isLoading(true);
//       var products = await ProductService.fetchProductsByStoreId(storeId);
//       productList.assignAll(products);
//     } catch (e) {
//       print("Error: $e");
//     } finally {
//       isLoading(false);
//     }
//   }
// }


import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/model/products_model.dart';
import 'package:delivero_app/model/store_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ProductController extends GetxController {
  int storeId;
   var isLoading = true.obs;
ProductController({ required this.storeId});
  var products = <Product>[].obs;
  String? token;

    @override
void onInit() {
  super.onInit();
  fetchproducts(); 
}

  

  
  Future<void> fetchproducts() async {
     SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString("access_token");
    try {
       isLoading(true);
      if (token == null) {
        throw Exception("Token is null");
      }

      final response = await http.get(
        Uri.parse('${baseUrl}getprouctsBystore/$storeId'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final List<dynamic> jsonResponse = json.decode(response.body);
        products.value = jsonResponse.map((product) => Product.fromJson(product)).toList();
        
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
