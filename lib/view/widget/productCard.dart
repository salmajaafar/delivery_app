import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/model/products_model.dart';
import 'package:delivero_app/view/screen/ShowProductDetailes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.dialog(ProductDetailsDialog(productId: product.id));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        
        height: 120, 
        child: Row(
         children: [
          Container(
            child: Image.network(
              product.image != null && product.image!.isNotEmpty
                  ? "${imgUrl}${product.image}"
                  : "",
              height: 300, 
              width: 100, 
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Ionicons.image_outline, size: 80,
      color: Colors.grey);
              },
            ),
          ),
          SizedBox(width: 20,),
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
                  product.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                           ),
               ],
             ),
           ),
          Spacer(),
           Text(
            "\$${product.price}",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: ColorsApp.secondaryColor,
            ),
          ),
       ], ),
      ),
    );
  }
}
