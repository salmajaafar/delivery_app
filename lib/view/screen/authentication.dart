import 'package:delivero_app/controller/auth_controller.dart';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/view/lottie/showDoneDialog.dart';
import 'package:delivero_app/view/widget/custom_button.dart';
import 'package:delivero_app/view/widget/Textfieldwidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Authentication extends StatelessWidget {
  const Authentication({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController controller =Get.put( AuthController());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ColorsApp.backgroundcolor,
        elevation: 0,
        title:const Text(
          "Sign In",
          style: TextStyle(color: ColorsApp.MainColor),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        const  Center(
            child: Column(children: [
              SizedBox(
                height: 30,
              ),
              Text(
                "WELCOME BACK",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 36,
                    color: ColorsApp.MainColor),
              ),
              SizedBox(
                height: 10,
              ),
              Text("Sign in with your password and phone Number",
                  style: TextStyle(color: ColorsApp.MainColor)),
            ]),
          ),
         const SizedBox(
            height: 100,
          ),
          Textfieldwidget(
            hinttext: "Enter your phone number",
            mycontroller: controller.phone,
            nameTextfield: 'Phone Number',
          ),
          const SizedBox(
            height: 35,
          ),
          Textfieldwidget(
            hinttext: "Enter your password",
            mycontroller: controller.password,
            nameTextfield: 'Password',
          ),
         
          Padding(
           padding: const EdgeInsets.only(top:  70,left: 60,right: 50),
            child: CustomButton(
              text: "Sign in",
              onPressed: 
              
              () {
               
               login_Services().login(context);
              },
            ),
          )
        ],
      ),
    );
  }
}
