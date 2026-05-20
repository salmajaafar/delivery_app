import 'package:delivero_app/core/constant/colors.dart';
import 'package:delivero_app/view/widget/forword_Icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Settingswitch extends StatelessWidget {
    final Color bgcolor;
  final Color iconcolor;
final String title;
final bool value;
final IconData icon;
final Function(bool)? onChanged; 
  const Settingswitch({super.key, required this.bgcolor, required this.iconcolor, required this.title,required this.value,
   required this.icon, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:bgcolor
                  // 
                ),
                child: Icon(
                  icon,
                color:iconcolor
              
                ),
              ),
               SizedBox(
                width: 20,
              ),
              Text(
                title,
               // 
              style: TextStyle(fontSize: 16,
              fontWeight: FontWeight.w500
              ),),
              Spacer(),
              Text(
                value?"on":"off",
                //,
              style: TextStyle(fontSize: 14,color: Colors.grey),),
              SizedBox(
                width: 10,
              ),
              CupertinoSwitch(value: value, onChanged: onChanged ,
              activeTrackColor: ColorsApp.MainColor,             )
    
            ],
          ),
        );
  }

 
  }
 