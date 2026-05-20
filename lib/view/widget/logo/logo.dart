import 'package:delivero_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            "D",
            style: TextStyle(color: ColorsApp.MainColor, fontSize: 31),
           
          ),
        ),
        Flexible(
          child: Text(
            "eli",
            style: TextStyle(color:ColorsApp.favColor , fontSize: 30),
           // overflow: TextOverflow.ellipsis,
          ),
        ),
        Flexible(
          child: Text(
            "ve",
            style: TextStyle(color: ColorsApp.secondaryColor, fontSize: 30),
            //overflow: TextOverflow.ellipsis,
          ),
        ),
        Flexible(
          child: Text(
            "ro",
            style: TextStyle(color: Color(0xffffc2d1), fontSize: 30),
            //overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}