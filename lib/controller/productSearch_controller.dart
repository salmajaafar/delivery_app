import 'dart:convert';
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/model/products_model.dart';
import 'package:delivero_app/view/widget/my_snackbare.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class ProductsearchController extends GetxController {
  final textcontroller = TextEditingController();
  final RxList<Product> searchResults = <Product>[].obs;

  int storeId = 0; 
  void setStoreId(int id) {
    storeId = id;
  }

  void search(String query) async {
    if (query.isEmpty) {
      searchResults.clear();
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("access_token");

    if (token == null) {
      MySnackbare.showSnackbar("Error", "Missing token");
      return;
    }

    try {
      final response = await http.get(
        Uri.parse('${baseUrl}search'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List jsonList = jsonDecode(response.body);

        searchResults.value = jsonList
            .map((item) => Product.fromJson(item))
            .where((product) =>
                product.name.toLowerCase().contains(query.toLowerCase()) &&
                product.storeId == storeId)
            .toList();

        print("Search results count: ${searchResults.length}");
        print('Response body: ${response.body}');

      } else {
        searchResults.clear();
        MySnackbare.showSnackbar("Error",
            "Failed to fetch products (${response.statusCode})");
      }
    } catch (e) {
      searchResults.clear();
      MySnackbare.showSnackbar("Exception", e.toString());
    }
  }

  @override
  void onClose() {
    textcontroller.dispose();
    super.onClose();
  }
}
