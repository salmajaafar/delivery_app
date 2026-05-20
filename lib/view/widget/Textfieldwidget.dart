import 'package:delivero_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Textfieldwidget extends StatelessWidget {
  final String? hinttext;
  final String nameTextfield;
 final TextEditingController mycontroller;
final Function(String)? onChanged;
  const Textfieldwidget({super.key, this.hinttext, required this.mycontroller,required this.nameTextfield, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
            padding:  EdgeInsets.symmetric(horizontal: 50.w),
            child: Text(
              nameTextfield,
              style: TextStyle(color: ColorsApp.MainColor),
            ),
          ),
           SizedBox(
            height: 5,
          ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: TextFormField(
            textDirection: TextDirection.ltr,
             
            controller:mycontroller,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.r),
                  borderSide: BorderSide(color: ColorsApp.MainColor)),
              fillColor: ColorsApp.backgroundcolor,
              filled: true,
              hintText: hinttext,
              
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'This field is required.';
              }
              if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                return 'You have to enter a valid 10-digit number.';
              }
              return null; 
            },
            onChanged: onChanged,
            keyboardType: TextInputType.number,
          ),
        ),
      ],
    );
  }
}
