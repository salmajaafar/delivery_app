import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color color;
  final VoidCallback onPressed;
  

  const CustomButton({
    Key? key,
    required this.text,
    this.icon,
    this.color = ColorsApp.MainColor,
     required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
   child:  ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(350.w, 50.h),
        backgroundColor: color,
        padding:  EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
      ),
      onPressed: onPressed,
      label:  Text(
            text,
            style:  TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
     icon:
      Icon(icon,size: 30,color: Colors.white),
        
       
      ),
    );
  }
}
