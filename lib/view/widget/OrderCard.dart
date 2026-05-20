import 'package:delivero_app/controller/product_controller.dart';
import 'package:delivero_app/view/screen/more_orderProducts.dart';
import 'package:delivero_app/view/widget/OrderCardFooter.dart';
import 'package:delivero_app/view/widget/OrderCardHeader.dart';
import 'package:delivero_app/view/widget/order_productsCard.dart';
import 'package:delivero_app/view/widget/productCard.dart';
import 'package:delivero_app/view/widget/productCard.dart';
import 'package:flutter/material.dart';
import 'package:delivero_app/model/order_model.dart';
import 'package:delivero_app/model/products_model.dart';
import 'package:get/get.dart';


class OrderCard extends StatelessWidget {
  final Order order;

  const OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final status = order.status.toLowerCase();
    final dateTime = DateTime.parse(order.CreatedAt);
final dateOnly = "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";


    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OrderCardHeader(order: order, status: status),
            SizedBox(height: 10),
            Text("Date:  ${dateOnly }\n", style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
            Divider(),
          
          Column(
        children: [
      ...order.products.take(3).map((product) => OrderProductscard(product: product)),
      if (order.products.length > 3)
        TextButton(
          onPressed: () {
          Get.to(()=> MoreOrderproducts) ;
          },
          child: Text("+${order.products.length - 3} more"),
        )
        ],
      ),
      
      
           
            SizedBox(height: 30,),
            OrderCardFooter(order: order),
          ],
        ),
      ),
    );
  }

}