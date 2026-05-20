import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/core/services/get_all_stores.dart';
import 'package:delivero_app/model/store_model.dart';
import 'package:delivero_app/view/screen/products.dart';
import 'package:delivero_app/view/widget/my_snackbare.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StoreList extends StatelessWidget {
  final StoreController storeController = Get.put(StoreController());

  StoreList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (storeController.stores.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 6),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: storeController.stores.map((store) {
              return InkWell(
                onTap: () {
                  MySnackbare.showSnackbar("Welcome to ${store.name}", "");
                  Get.to(() => Products(store_Id: store.id));
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 16),
                  width: 200,
                  height: 50,
                  decoration: BoxDecoration(
                    color: ColorsApp.backgroundcolor,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image.network(
                          "http://127.0.0.1:8080/storage/${store.image}",
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(
                            Icons.store,
                            size: 50,
                            color: ColorsApp.detailsColor,
                          ),
                        ),
                      ),
                      const SizedBox(width:1),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              store.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: ColorsApp.secondaryColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                // Expanded(
                                //   child: 
                                  Text(
                                    store.address,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: ColorsApp.detailsColor,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                // ),
                              const SizedBox(width:20),
                               //Spacer(),
                                Text(
                                  store.phone,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: ColorsApp.detailsColor,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      );
    });
  }
}
