import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/model/products_model.dart';
import 'package:delivero_app/view/screen/ShowProductDetailes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';

class OrderProductscard extends StatelessWidget {
  final Product product;

  const OrderProductscard({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return 
       Container(
        margin: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 16.0),
        
        height: 60, 
        child: Row(
         children: [
          ClipOval(
            child: Container(
              child: Image.network(
                product.image != null && product.image!.isNotEmpty
                    ? "${imgUrl}${product.image}"
                    : "",
                height: 60, 
                width: 60, 
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Ionicons.image_outline, size: 20,
                  color: Colors.grey);
                },
              ),
            ),
          ),
          SizedBox(width: 8,),
           Center(
             child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Text(
                  product.name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ColorsApp.secondaryColor,
                  ),
                           ),
                           Text(
                 "Quantity : ${product.orderedQuantity} ",
                 
                           ),
               ],
             ),
           ),
          Spacer(),
           Text(
            "\$${product.price}",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              
            ),
          ),
       ], ),
       );
   
  }
}
