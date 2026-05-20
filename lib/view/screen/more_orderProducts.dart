import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/model/products_model.dart';
import 'package:delivero_app/view/widget/order_productsCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MoreOrderproducts extends StatelessWidget {
  final List<Product> products;

  MoreOrderproducts({Key? key, required this.products}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.backgroundcolor,
      appBar: AppBar(
        backgroundColor: ColorsApp.backgroundcolor,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.chevron_left_outlined),
          color: ColorsApp.MainColor,
        ),
        title: Text("All Order Products", style: TextStyle(color: ColorsApp.MainColor)),
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return OrderProductscard(product: products[index]);
        },
      ),
    );
  }
}
