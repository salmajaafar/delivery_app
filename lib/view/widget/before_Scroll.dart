import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/view/screen/search.dart';
import 'package:delivero_app/view/widget/logo/logo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class BeforeScroll extends StatelessWidget {
  const BeforeScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
                    color: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 14.0),
                                child: Logo(),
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
                                  onPressed: () {},
                                ),
                              ),
                            ),
                          ],
                        ),
                      
                        Padding(
                       //  padding: EdgeInsets.only(top:10,bottom: 10,),
                        padding: EdgeInsets.all( 10,),
                          child:InkWell(
        onTap: () {
          // عند النقر على الـ Row أو المنطقة المحيطة بـ TextField، سيتم الانتقال إلى صفحة البحث
          Get.to(() => Search());  // التنقل إلى صفحة البحث
        },
                        child:    TextField(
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
                              fillColor: Colors.white,//f7f7f7
                              
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide(color:Color(0xfff7f7f7),width: 2),
                                
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide(color:ColorsApp.MainColor),
                                
                              ),
                            ),
                          ),
                          ),
                        ),
                      ],
                    ),
                  );}}