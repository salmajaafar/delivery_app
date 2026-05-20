
import 'package:delivero_app/model/products_model.dart';

class Order {
  final int id;
 final int user_id;
  final String status;
  final String CreatedAt;
  final String updated_at;
  final List<Product> products;

  Order(
      {required this.id,
      required this.status,
      required this.CreatedAt,
      required this.products, required this.user_id, 
      required this.updated_at, });
  factory Order.fromJson(Map<String, dynamic> json) {
    var productList =
        (json["products"] as List).map((p) => Product.fromJson(p)).toList();
    return Order(
     
        id: json["id"],
        status: json["status"],
        CreatedAt: json["created_at"],
        products: productList,
         user_id: json["user_id"],
         updated_at:json["updated_at"]);
  }
}
