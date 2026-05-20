//

import 'dart:convert';

import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/core/services/storage_services.dart';
import 'package:delivero_app/view/widget/my_snackbare.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class StoresearchController extends GetxController {
  final textcontroller = TextEditingController();
  RxList<dynamic> searchResults = <dynamic>[].obs;
  void search(String query) async {
    if (query.isEmpty) {
      searchResults.clear();
      return;
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("access_token");

    if (token == null) throw Exception("Token is null");

    var response =
        await http.get(Uri.parse('${baseUrl}searchstores'), headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      List allStores = data["stores"];
      searchResults.value = allStores
          .where((store) => store["name"]
              .toString()
              .toLowerCase()
              .contains(query.toLowerCase()))
          .toList();

    }else{
      searchResults.clear();
      MySnackbare.showSnackbar("error", "failed fetch stores ${response.statusCode}");
    }
  }
  @override
  void onClose(){
    textcontroller.dispose();
    super.onClose();
  }
}
