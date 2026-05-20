import 'package:delivero_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Themes {
  static ThemeData customDarkTheme = ThemeData.dark().copyWith(
//appBarTheme: AppBarTheme(color: Colors.grey.shade100),
appBarTheme: AppBarTheme(color: Color(0xff353238),),
scaffoldBackgroundColor: Color(0xff353238),
hintColor: ColorsApp.secondaryColor

  );
  static ThemeData customLightTheme = ThemeData.light().copyWith(scaffoldBackgroundColor: ColorsApp.backgroundcolor);
}
//#1f1f1f