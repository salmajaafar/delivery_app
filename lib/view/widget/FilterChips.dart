 import 'package:delivero_app/controller/orders_controller.dart';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:flutter/material.dart';


Widget buildFilterChips(OrdersController controller) {
  final filters = ["All", "pending", "completed", "canceled"];

  
  Color getFilterColor(String filter) {
    switch (filter.toLowerCase()) {
      case "pending":
        return Colors.amber;
      case "completed":
        return Colors.green;
      case "canceled":
        return Colors.red;
      default:
        return ColorsApp.favColor;
    }
  }

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: filters.map((filter) {
      final isSelected = controller.selectedFilter.value == filter;

      return ChoiceChip(
        label: Text(
          filter,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
        selected: isSelected,
        selectedColor: getFilterColor(filter), 
        backgroundColor: Colors.grey.shade200, 
        onSelected: (_) => controller.selectedFilter.value = filter,
      );
    }).toList(),
  );
}
