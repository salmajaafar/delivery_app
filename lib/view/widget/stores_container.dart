import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/core/services/api.dart';

import 'package:flutter/material.dart';

class StoresContainer extends StatelessWidget {
 
  const StoresContainer({super.key, });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorsApp.MainColor, width: 2),
        image: DecorationImage(
          image: AssetImage("assets/images/d.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
