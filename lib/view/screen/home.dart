// import 'package:delivero_app/controller/is_trend_controller.dart';
// import 'package:delivero_app/controller/scrollcontroller.dart';
// import 'package:delivero_app/view/widget/before_Scroll.dart';
// import 'package:delivero_app/view/widget/duringScroll.dart';
// import 'package:delivero_app/view/widget/productCard.dart';
// import 'package:delivero_app/view/screen/storesScreen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class Home extends StatelessWidget {
//   Home({super.key});

//   final ScrollControllerX scrollControllerX = Get.put(ScrollControllerX());
//   final IsTrendController productController = Get.put(IsTrendController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: NotificationListener<ScrollNotification>(
//         onNotification: (scrollNotification) {
//           if (scrollNotification.metrics.pixels > 60) {
//             scrollControllerX.isScrolled.value = true;
//           } else {
//             scrollControllerX.isScrolled.value = false;
//           }
//           return false;
//         },
//         child: CustomScrollView(
//           controller: scrollControllerX.scrollController,
//           slivers: [
//             SliverToBoxAdapter(
//               child: Obx(() => scrollControllerX.isScrolled.value
//                   ? Duringscroll()
//                   : BeforeScroll()),
//             ),

//             SliverToBoxAdapter(
//               child: SizedBox(height: 70, child: StoreList()),
//             ),

//             /// إذا كان تحميل المنتجات جاري
//             if (productController.isLoading.value)
//               SliverFillRemaining(
//                 child: Center(child: CircularProgressIndicator()),
//               )
//             else
//               SliverPadding(
//                 padding: const EdgeInsets.all(16.0),
//                 sliver: SliverGrid(
//                   delegate: SliverChildBuilderDelegate(
//                     (context, index) {
//                       return ProductCard(
//                           product: productController.productstrendy[index]);
//                     },
//                     childCount: productController.productstrendy.length,
//                   ),
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 10,
//                     mainAxisSpacing: 10,
//                     childAspectRatio: 0.7,
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:delivero_app/controller/is_trend_controller.dart';
import 'package:delivero_app/core/services/get_all_stores.dart';
import 'package:delivero_app/model/store_model.dart';
import 'package:delivero_app/view/widget/before_Scroll.dart';
import 'package:delivero_app/view/widget/duringScroll.dart';
import 'package:delivero_app/view/widget/image_Container.dart';
import 'package:delivero_app/view/widget/productCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:delivero_app/controller/scrollcontroller.dart';
import 'package:delivero_app/view/widget/logo/logo.dart';
import 'package:delivero_app/view/screen/storesScreen.dart';

class Home extends StatelessWidget {
  final ScrollControllerX controller = Get.put(ScrollControllerX());
  final IsTrendController productController = Get.put(IsTrendController());

  Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() {
            return controller.isScrolled.value
                ? Duringscroll() //
                : BeforeScroll();
          }),
          SizedBox(height: 70, child: StoreList()),
          Container(
            height:50,
              child: Center(
                  child: Text(
            "Trendy Products:",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ))),
         Expanded(
  child: Obx(() {
    if (productController.isLoading.value) {
      return Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      controller: controller.scrollController,
      itemCount: productController.productstrendy.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          child: ProductCard(product: productController.productstrendy[index]),
        );
      },
    );
  }),
),

        ],
      ),
    );
  }
}
