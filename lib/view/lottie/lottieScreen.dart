import 'package:delivero_app/view/screen/log_in.dart';
import 'package:delivero_app/view/widget/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ionicons/ionicons.dart';
import 'package:lottie/lottie.dart';

class Lottiescreen extends StatelessWidget {
  const Lottiescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child:Lottie.asset("assets/lottie/Animation - 1744276304425.json"),
                    
                  ),
                  SizedBox(height: 70,),
                  CustomButton(text:"Order with Delivero app" , onPressed: (){
                    Get.to(()=>logIn(),
                    );
                  
                  },
                  icon:(Icons.delivery_dining),
                  )
                ],
              );
  }
}