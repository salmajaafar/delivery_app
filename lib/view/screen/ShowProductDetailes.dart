// product_details_dialog.dart

import 'package:delivero_app/controller/detailsProduct_controller.dart';
import 'package:delivero_app/controller/store_order_controller.dart';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/view/widget/my_snackbare.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';

class ProductDetailsDialog extends StatelessWidget {
  final int productId;

  ProductDetailsDialog({Key? key, required this.productId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetailsproductController(productId));

    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }

      final product = controller.productData;

      return AlertDialog(
        backgroundColor: ColorsApp.backgroundcolor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: SingleChildScrollView(
          child: Container(
            height: 400,
            width: 300,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    "http://127.0.0.1:8080/storage/${product['image']}",
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Ionicons.image_outline, size: 180, color: Colors.grey),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      product['name'] ?? '',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(Ionicons.heart, color: ColorsApp.errorColor),
                      onPressed: () {},
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  product['description'] ?? '',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '${product['price']}\$',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: ColorsApp.secondaryColor,
                      ),
                    ),
                    Spacer(),
                    IconButton(
  icon: Icon(Ionicons.cart, color: ColorsApp.MainColor),
  onPressed: () async {
    final quantity = controller.quantity.value;

    if (quantity == 0) {
      MySnackbare.showSnackbar("تنبيه", "يرجى تحديد الكمية قبل الإضافة");
      return;
    }

    final orderController = StoreOrderController(product['id'], quantity);
    await orderController.cart();
  },
),

                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: Icon(Ionicons.add_circle, color: ColorsApp.MainColor),
                      onPressed: () {
                        controller.quantity.value++;
                      },
                    ),
                    Obx(() => Text("${controller.quantity.value}",
                        style: TextStyle(fontSize: 18))),
                    IconButton(
                      icon: Icon(Ionicons.remove_circle, color: ColorsApp.MainColor),
                      onPressed: () {
                        if (controller.quantity.value > 0) {
                          controller.quantity.value--;
                          if (controller.quantity.value == 0) {
                            MySnackbare.showSnackbar("Alert:", "The product has been removed from the cart");
                          }
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text("Cancel", style: TextStyle(color: Colors.black)),
          ),
        ],
      );
    });
  }
}
