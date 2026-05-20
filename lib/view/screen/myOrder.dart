import 'package:delivero_app/controller/orders_controller.dart';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/model/order_model.dart';
import 'package:delivero_app/model/products_model.dart';
import 'package:delivero_app/view/widget/FilterChips.dart';
import 'package:delivero_app/view/widget/OrderCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class OrdersScreen extends StatelessWidget {
  final OrdersController controller = Get.put(OrdersController());

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        title: Text("My Orders :",style: TextStyle(fontWeight: FontWeight.w600),),
        backgroundColor: ColorsApp.backgroundcolor,
       bottom:PreferredSize(preferredSize: Size.fromHeight(50), child: Obx(()=>buildFilterChips(controller))),
       automaticallyImplyLeading:false
      ),
      body: Obx(() {
       if(controller.isLoading.value){
        return Center(child: CircularProgressIndicator(),);
       }

        final visibleOrders;
        if(controller.selectedFilter.value=="All"){
visibleOrders=controller.orders;
        }else{
          visibleOrders=controller.orders.where((order){
            return order.status.toLowerCase()==controller.selectedFilter.value.toLowerCase();
          }).toList();
        }

        if (visibleOrders.isEmpty) {
          return Center(child: Text("No orders found for selected filter."));
        }

        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: ListView.builder(
            itemCount:visibleOrders.length,
            
            itemBuilder: (BuildContext context, int index) {
              return  OrderCard(order: visibleOrders[index]);
            },
          )
        );
      }),
    );
  }

 
}

