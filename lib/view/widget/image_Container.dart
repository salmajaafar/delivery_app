import 'package:delivero_app/core/constant/colors.dart';

import 'package:flutter/material.dart';

class ImageContainer extends StatelessWidget {
  final String imageUrl;
  

   ImageContainer({super.key, required this.imageUrl,}) ;
 //final Widget? logo;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      //child:logo,
      width: 200,
      height: 200, 
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color:ColorsApp.MainColor, width: 2),
        image: DecorationImage(
          image: AssetImage(imageUrl), 
          fit: BoxFit.cover, 
           
        ),
      ), 
    );
  }
}
