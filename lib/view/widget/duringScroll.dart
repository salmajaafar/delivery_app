// import 'package:delivero_app/core/constant/colors.dart';
// import 'package:flutter/material.dart';

// class Duringscroll extends StatelessWidget {
//   const Duringscroll({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return  Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: TextField(
//                             decoration: InputDecoration(
//                               hintText: "Search on Delivero",
//                               prefixIcon: Icon(Icons.search, color: ColorsApp.MainColor),
//                               suffixIcon: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   IconButton(
//                                     icon: Icon(Icons.mic, color: ColorsApp.MainColor),
//                                     onPressed: () {},
//                                   ),
//                                   IconButton(
//                                     icon: Icon(Icons.camera_alt, color: ColorsApp.MainColor),
//                                     onPressed: () {},
//                                   ),
//                                 ],
//                               ),
//                               filled: true,
//                               fillColor: Colors.white,
//                              enabledBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(30),
//                                 borderSide: BorderSide(color:Color(0xfff7f7f7),width: 2),
                                
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(30),
//                                 borderSide: BorderSide(color:ColorsApp.MainColor),
                                
//                               ),
//                             ),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(10),
//                           child: Container(
//                             decoration: const BoxDecoration(
//                               color: Color(0xffb45c6c),
//                               shape: BoxShape.circle,
//                             ),
//                             child: IconButton(
//                               icon: const Icon(
//                                 Icons.shopping_cart,
//                                 color: Colors.white,
//                               ),
//                               onPressed: () {},
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//   }
// }


import 'package:delivero_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:delivero_app/view/screen/search.dart';  // استيراد صفحة البحث

class Duringscroll extends StatelessWidget {
  const Duringscroll({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: InkWell(
        onTap: () {
          
          Get.to(() => Search());  
        },
        child: Row(
          children: [
            Expanded(
              // padding: EdgeInsets.only(top:10,bottom: 10),
              child: TextField(
                enabled: false, 
                decoration: InputDecoration(
                  hintText: "Search on Delivero",
                  prefixIcon: Icon(Icons.search, color: ColorsApp.MainColor),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.mic, color: ColorsApp.MainColor),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: Icon(Icons.camera_alt, color: ColorsApp.MainColor),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Color(0xfff7f7f7), width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: ColorsApp.MainColor),
                ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                decoration: const BoxDecoration(
                  color: ColorsApp.MainColor,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.shopping_cart,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    
                    print("تم الضغط على سلة التسوق");
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
