import 'package:delivero_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:delivero_app/controller/productSearch_controller.dart';

class SearchProductsView extends StatelessWidget {
  final ProductsearchController productsearchController =
      Get.find<ProductsearchController>();

  SearchProductsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: TextField(
        controller: productsearchController.textcontroller,
        onChanged: (value) => productsearchController.search(value),
        decoration: InputDecoration(
          hintText: "Search on Delivero",
          prefixIcon: Icon(Icons.search, color: ColorsApp.MainColor),
          filled: true,
          fillColor: Color(0xfff5f5f5),
           focusColor:Color(0xfff5f5f5) ,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          // border: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(30),
          //   borderSide:
          //       const BorderSide(color: Color(0xfff7f7f7), width: 2),
          // ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide:
                const BorderSide(color: ColorsApp.MainColor, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide:
                BorderSide(color:ColorsApp.MainColor, width: 2),
          ),
        ),
      ),
    );
  }
}
