// import 'dart:convert';
// import 'package:delivero_app/model/products_model.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// import 'package:shared_preferences/shared_preferences.dart';

// class ProductService {
  

//   static Future<List<Product>> fetchProductsByStoreId(int storeId) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString("access_token");

//     if (token == null) {
//       throw Exception("Token is missing");
//     }

//     final response = await http.get(
//       Uri.parse('http://127.0.0.1:8080/api/getprouctsBystore/$storeId'), 
//       headers: {
//         'Authorization': 'Bearer $token',
//         'Accept': 'application/json',
//       },
//     );

//     if (response.statusCode == 200) {
//       List<dynamic> body = json.decode(response.body);
//       return body.map((json) => Product.fromJson(json)).toList();
//     } else {
//       throw Exception("Failed to load products: ${response.statusCode}");
//     }
//   }
// }
