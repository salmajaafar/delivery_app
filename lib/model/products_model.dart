class Product {
  final int id;
  final String name;
  final String description;
  final String price;
  final int quantity;
  final String? image;
  final int storeId;
  final String? created_at;
  final String ?updated_at;
  final int? is_trend;
   final int orderedQuantity;
  final int orderId;

  Product( {this.created_at, this.updated_at, this.is_trend, 
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    this.image,
    required this.storeId, required this.orderedQuantity,
     required this.orderId, 
  });

  factory Product.fromJson(Map<String, dynamic> json) {
     final pivot = json['pivot'];
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      quantity: json['quantity'],
      image: json['image'],
      storeId: json['store_id'],
      created_at: json['created_at'],
      updated_at: json['updated_at'],
      is_trend: json['is_trend'],
      orderedQuantity: pivot != null && pivot['quantity'] != null
        ? pivot['quantity']
        : 0,
        orderId: pivot != null && pivot['order_id'] != null ? pivot['order_id'] : 0,
    );
  }
}
