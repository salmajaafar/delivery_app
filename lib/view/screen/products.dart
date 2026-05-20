import 'package:delivero_app/controller/productSearch_controller.dart';
import 'package:delivero_app/controller/product_controller.dart';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/view/screen/Product_Search.dart';
import 'package:delivero_app/view/widget/productCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Products extends StatelessWidget {
  final int store_Id;

  Products({Key? key, required this.store_Id}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ProductController productController =
        Get.put(ProductController(storeId: store_Id));

    final ProductsearchController searchController =
        Get.put(ProductsearchController());

    
    searchController.setStoreId(store_Id);

    return Scaffold(
      backgroundColor: ColorsApp.backgroundcolor,
      body: SafeArea(
        child: Column(
          children: [
            
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(Icons.chevron_left_outlined),
                    color: ColorsApp.MainColor,
                  ),
                  Expanded(child: SearchProductsView()),
                ],
              ),
            ),

          
            Expanded(
              child: Obx(() {
                final isSearching =
                    searchController.textcontroller.text.isNotEmpty;
                final hasResults = searchController.searchResults.isNotEmpty;

                if (isSearching) {
                  if (hasResults) {
                    return ListView.builder(
                      itemCount: searchController.searchResults.length,
                      itemBuilder: (context, index) {
                        final product = searchController.searchResults[index];
                        return ProductCard(product: product);
                      },
                    );
                  } else {
                    return Center(child: Text(" No result"));
                  }
                }

                
                if (productController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                } else {
                  return ListView.builder(
                    itemCount: productController.products.length,
                    itemBuilder: (context, index) {
                      return ProductCard(
                          product: productController.products[index]);
                    },
                  );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}
