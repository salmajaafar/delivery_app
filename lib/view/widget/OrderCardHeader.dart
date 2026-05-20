import 'package:delivero_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:delivero_app/model/order_model.dart';

class OrderCardHeader extends StatelessWidget {
 final Order order;
  final String status;

  const OrderCardHeader({required this.order, required this.status});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(child: Text("${order.id}",style: TextStyle(color: ColorsApp.backgroundcolor),),backgroundColor: ColorsApp.detailsColor,),
        SizedBox(width: 8),
        Expanded(
          child: Text("Order #${order.id}", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        Text(getStatusLabel(status), style: TextStyle(fontSize: 12)),
      ],
    );
  }

  String getStatusLabel(String status) {
    switch (status) {
      case "pending":
        return "🟡 In Progress";
      case "completed":
        return "✅ Completed";
      case "canceled":
        return "❌ Canceled";
      default:
        return "Unknown";
    }
  }
}
