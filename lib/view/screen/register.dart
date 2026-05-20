import 'package:delivero_app/controller/sign_up_controller.dart';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/core/constant/imageconstant.dart';
import 'package:delivero_app/view/widget/custom_button.dart';
import 'package:delivero_app/view/widget/image_Container.dart';
import 'package:delivero_app/view/widget/Textfieldwidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
   
    final SignUpController controller = Get.put(SignUpController());

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ColorsApp.backgroundcolor,
        elevation: 0,
        title: Text(
          "Sign Up",
          style: TextStyle(color: ColorsApp.MainColor),
        ),
      ),
      body: ListView(
        children: [
          Center(
            child: Column(
              children: [
                SizedBox(height: 30),
                ImageContainer(imageUrl: Imageconstant.onboardingImageThree),
              ],
            ),
          ),
          SizedBox(height: 30),
          Textfieldwidget(
            hinttext: "Enter your First Name",
            mycontroller: controller.name,
            nameTextfield: 'First Name',
          ),
          SizedBox(height: 10),
          Textfieldwidget(
            hinttext: "Enter your Last Name",
            mycontroller: controller.lastname,
            nameTextfield: 'Last Name',
          ),
          SizedBox(height: 10),
          Textfieldwidget(
            hinttext: "Enter your phone number",
            mycontroller: controller.phone,
            nameTextfield: 'Phone Number',
          ),
          SizedBox(height: 10),
          Textfieldwidget(
            hinttext: "Enter your password",
            mycontroller: controller.password,
            nameTextfield: 'Password',
          ),
          SizedBox(height: 10),
          Textfieldwidget(
            hinttext: "Confirm your password",
            mycontroller: controller.passwordConfirmation,
            nameTextfield: 'Confirm Password',
          ),
          SizedBox(height: 10),
          Textfieldwidget(
            hinttext: "Enter your Address",
            mycontroller: controller.address,
            nameTextfield: 'Address',
          ),
          Padding(
            padding: const EdgeInsets.all(60),
            child: CustomButton(
              text: "Sign Up",
              onPressed: () {
               
                controller.signUp();
              },
            ),
          )
        ],
      ),
    );
  }
}
