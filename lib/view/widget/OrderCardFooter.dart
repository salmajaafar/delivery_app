import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/model/order_model.dart';
import 'package:delivero_app/view/screen/details_order_product.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderCardFooter extends StatelessWidget {
  final Order order;

  const OrderCardFooter({required this.order});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Total: \$${calculateTotal(order.products)}",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorsApp.detailsColor,
            foregroundColor: ColorsApp.backgroundcolor,
          ),
          onPressed: () {
            Get.to(() => OrderDetailsPage(order: order));
          },
          child: Text("More Details"),
        ),
      ],
    );
  }

  double calculateTotal(List products) {
    return products.fold(
      0.0,
      (sum, product) => sum + ((double.tryParse(product.price) ?? 0.0) * product.orderedQuantity),
    );
  }
}
