import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/model/order_model.dart';
import 'package:flutter/material.dart';

class OrderDetailsPage extends StatelessWidget {
  final Order order;

  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details',style: TextStyle(color: ColorsApp.backgroundcolor),),
        backgroundColor: ColorsApp.MainColor,
        iconTheme: IconThemeData(color: ColorsApp.backgroundcolor),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Order #${order.id}", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text("Status: "),
                        Chip(
                          label: Text(order.status),
                          backgroundColor: order.status == 'completed' ? ColorsApp.detailsColor : Colors.orange,
                          labelStyle: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    Text("User ID: ${order.user_id}"),
                    Text("Created At: ${order.CreatedAt}"),
                    Text("Updated At: ${order.updated_at}"),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Products", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ...order.products.map((product) => Card(
              margin: const EdgeInsets.symmetric(vertical: 10),
              elevation: 3,
              child: ListTile(
                title: Text(product.name, style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.description), 
                        Text("Price: \$${product.price}"),
                        Text("Available Quantity: ${product.quantity}"),
                        Text("Ordered Quantity: ${product.orderedQuantity}"),
                        Text("Store ID: ${product.storeId}"),
                        
                      ],
                    ),
                    Spacer(),
                    if (product.is_trend == 1)
                          Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Chip(
                              label: Text("Trending",style: TextStyle(color:ColorsApp.backgroundcolor, ),),
                              backgroundColor: ColorsApp.detailsColor
                            ),
                          ),
                  ],
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
