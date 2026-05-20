import 'dart:convert';
import 'package:http/http.dart' as http;

//windows
 //const String baseUrl = "http://127.0.0.1:8080/api/";
  //const String imgUrl = "http://127.0.0.1:8080/storage/";

  //ld player
  const String baseUrl = "http://192.168.136.95:8080/api/";
 const String imgUrl = "http://192.168.136.95:8080/storage/";
// class CallApi {
  
  

  

//   Future<List<dynamic>> get({required String url}) async {
//     try {
//       final response = await http.get(Uri.parse(baseUrl + url));

//       if (response.statusCode == 200) {
//         return jsonDecode(response.body);
//       } else {
//         throw Exception("Error: ${response.statusCode}");
//       }
//     } catch (e) {
//       throw Exception("Failed to fetch data: $e");
//     }
//   }
// }
