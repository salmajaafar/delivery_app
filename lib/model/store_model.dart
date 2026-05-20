
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/model/image_model.dart';

class Store {
  final String name;
  final int id;
  final String phone;
  final String address;
  final String created_at;
  final String updated_at;
 final String image;
//final ImageModel image;

  Store({
    required this.image,
    required this.name,
    required this.phone,
    required this.address,
    required this.created_at,
    required this.updated_at,
    required this.id,
  });

  factory Store.fromJson(Map<String, dynamic> jsonData) {
   
    return Store(
    image: jsonData['image'],
  //  //!= null ?  '$baseUrl${jsonData['image']}': '',
    //  != null ? imgUrl + jsonData['image'] : '',
      id: jsonData['id'] ?? 0,
      name: jsonData['name'] ?? '',
      phone: jsonData['phone'] ?? '',
      address: jsonData['address'] ?? '',
      created_at: jsonData['created_at'] ?? '',
      updated_at: jsonData['updated_at'] ?? '',
    );
  }
}
