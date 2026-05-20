// store_order_controller.dart

import 'dart:convert';
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/view/widget/error_bottomsheet.dart';
import 'package:delivero_app/view/widget/my_snackbare.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class StoreOrderController extends GetxController {
  final int productId;
  final int quantity;

  StoreOrderController(this.productId, this.quantity);

  Future<void> cart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("access_token");

    if (token == null) {
      throw Exception("Token is null");
    }

    var response = await http.post(
      Uri.parse("${baseUrl}orders/$productId"),
      body: {
        "quantity": quantity.toString(),
      },
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
        "Content-Type": "multipart/form-data"
      },
    );

    if (response.statusCode == 201) {
  MySnackbare.showSnackbar("Success", "Product added to cart");
} else if(response.statusCode == 400){
  print( "sorry, the available_quantity is : 0");
}
else{
  ErrorBottomSheet.showErrorBottomSheet(
    title: "Failed",
    message: "Could not add product (${response.statusCode})",
  );
}

  }
}
