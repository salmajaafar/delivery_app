// class UserModel {
//   int id;
//   String name;
//   String lastname;
//   String phone;
//   String address;
//   String image;

//   UserModel({
//     required this.id,
//     required this.name,
//     required this.lastname,
//     required this.phone,
//     required this.address,
//     required this.image,
//   });

//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       lastname: json['lastname'] ?? '',
//       phone: json['phone'] ?? '',
//       address: json['address'] ?? '',
//       image: json['image'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'lastname': lastname,
//       'phone': phone,
//       'address': address,
//       'image': image,
//     };
//   }
// }
class User {
  String? id;
  String? name;
  String? lastname;
  String? address;
  String? phone;
  String? image;
String? created_at;
  String? updated_at;
  User({
    this.id,
    this.name,
    this.address,
    this.phone,
    this.image,
    this.lastname,
    this.created_at,
    this.updated_at
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    phone = json['phone'];
    image = json['image'];
    lastname= json['lastname'];
    created_at=json["created_at"];
    updated_at=json["updated_at"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['lastname'] = lastname;
    data['phone'] = phone;
    data['image'] = image;
    data["updated_at"]=updated_at;
    data["created_at"]=created_at;
    return data;
  }
}
