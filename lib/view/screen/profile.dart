import 'package:delivero_app/controller/profile_controller.dart';
import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/core/services/api.dart';
import 'package:delivero_app/view/widget/custom_button.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfilePage extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(
              Icons.chevron_left_outlined,
              color: ColorsApp.MainColor,
            )),
        leadingWidth: 50,
        title: Text(
          'Edit Profile',
          style: TextStyle(color: ColorsApp.MainColor),
        ),
        backgroundColor: ColorsApp.backgroundcolor,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Obx(() => Column(
                  children: [
                    Text(
                      "Welcome ${controller.name.value}",
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 26),
                    ),
                    SizedBox(height: 16),
                    GestureDetector(
                      onTap: controller.pickImage,
                      child: CircleAvatar(
                        radius: 70,
                        backgroundImage: controller.profileImage.value != null
                            ? FileImage(controller.profileImage.value!)
                            : (controller.imageUrl.value.isNotEmpty
                                ? NetworkImage(
                                        '${baseUrl}${controller.imageUrl.value}')
                                    as ImageProvider
                                : AssetImage('assets/images/person.jpg')),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                )),
            TextFormField(
                textDirection: TextDirection.ltr,
                controller: controller.nameController,
                onChanged: (value) => controller.name.value = value,
                decoration: InputDecoration(
                  labelText: 'Name',
                  labelStyle: TextStyle(color: ColorsApp.MainColor),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: ColorsApp.MainColor)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: ColorsApp.MainColor),
                  ),
                  fillColor: ColorsApp.backgroundcolor,
                  filled: true,
                )),
            SizedBox(
              height: 15,
            ),
            TextFormField(
                textDirection: TextDirection.ltr,
                keyboardType: TextInputType.phone,
                controller: controller.phoneController,
                onChanged: (value) => controller.phone.value = value,
                decoration: InputDecoration(
                  labelText: 'Phone',
                  labelStyle: TextStyle(color: ColorsApp.MainColor),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: ColorsApp.MainColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: ColorsApp.MainColor),
                  ),
                  fillColor: ColorsApp.backgroundcolor,
                  filled: true,
                )),
            SizedBox(
              height: 15,
            ),
            TextFormField(
                textDirection: TextDirection.ltr,
                controller: controller.addressController,
                onChanged: (value) => controller.address.value = value,
                decoration: InputDecoration(
                  labelText: 'Address',
                  labelStyle: TextStyle(color: ColorsApp.MainColor),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: ColorsApp.MainColor)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: ColorsApp.MainColor),
                  ),
                  fillColor: ColorsApp.backgroundcolor,
                  filled: true,
                )),
            SizedBox(
              height: 15,
            ),
            TextFormField(
                textDirection: TextDirection.ltr,
                controller: controller.passwordController,
                onChanged: (value) => controller.password.value = value,
                decoration: InputDecoration(
                  labelText: 'password',
                  labelStyle: TextStyle(color: ColorsApp.MainColor),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: ColorsApp.MainColor)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: ColorsApp.MainColor),
                  ),
                  fillColor: ColorsApp.backgroundcolor,
                  filled: true,
                )),
            SizedBox(
              height: 15,
            ),
            TextFormField(
                textDirection: TextDirection.ltr,
                controller: controller.password_confirmcontroller,
                onChanged: (value) =>
                    controller.password_confirmation.value = value,
                decoration: InputDecoration(
                  labelText: 'password confirmation',
                  labelStyle: TextStyle(color: ColorsApp.MainColor),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: ColorsApp.MainColor)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: ColorsApp.MainColor),
                  ),
                  fillColor: ColorsApp.backgroundcolor,
                  filled: true,
                )),
            SizedBox(height: 45),
            CustomButton(
              text: 'Save Changes',
              onPressed: () => controller.updateProfileData(),
            )
          ],
        ),
      ),
    );
  }
}
