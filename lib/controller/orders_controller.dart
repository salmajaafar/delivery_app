import 'dart:convert';
import 'package:delivero_app/core/services/api.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:delivero_app/model/order_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
class OrdersController extends GetxController{
  var selectedFilter = 'All'.obs;
  RxList<Order> orders=<Order>[].obs;
  RxBool isLoading=true.obs;

  @override
  void onInit(){
    super.onInit();
    fetchOrders();
  }
Future<void> fetchOrders() async {
try {
      isLoading(true);
   SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("access_token");

    if (token == null) throw Exception("Token is null");
  final response = await http.get(Uri.parse('${baseUrl}orders'),
   headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    }
  );

  if (response.statusCode == 200) {
    List<dynamic> data = json.decode(response.body);
    orders.value= data.map((orderJson) => Order.fromJson(orderJson)).toList();
  } else {
    throw Exception('failed fetching orders');
  }
} catch (e) {
      print("Error fetching orders: $e");
    } finally {
      isLoading(false);
    }
}}

