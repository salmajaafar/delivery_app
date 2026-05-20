import 'package:delivero_app/view/screen/products.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:delivero_app/core/constant/colors.dart';
//import 'package:delivero_app/controller/search_controller.dart';


import 'package:delivero_app/controller/StoreSearch_controller.dart' as mysearch;



class Search extends StatelessWidget {
 final mysearch.StoresearchController controller = Get.put(mysearch.StoresearchController());

  Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search Page"),
      backgroundColor: ColorsApp.backgroundcolor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
             SizedBox(height: 20),
            TextField(
              controller: controller.textcontroller,
              onChanged: (val) => controller.search(val),
              decoration: InputDecoration(
                hintText: "Search on Delivero",
                prefixIcon: Icon(Icons.search, color: ColorsApp.MainColor),
                filled: true,
                fillColor: Color(0xfff3f3f3),
                focusColor:Color(0xfff3f3f3) ,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Color(0xfff3f3f3), width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: ColorsApp.MainColor),
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                if (controller.searchResults.isEmpty) {
                  return Center(child: Text("No Results"));
                }

                return ListView.builder(
                  itemCount: controller.searchResults.length,
                  itemBuilder: (context, index) {
                    final store = controller.searchResults[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                          "http://127.0.0.1:8080/storage/${store["image"]}",
                        ),
                      ),
                      title: Text(store['name']),
                      subtitle: Text(store['address'] ?? ''),
                      onTap: () {
                        Get.to(() =>  Products(store_Id: store["id"],));
                      },
                    );
                  },
                );
              }),
            ),




            
          ],
        ),
      ),
    );
  }
}
