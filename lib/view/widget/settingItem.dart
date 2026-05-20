import 'package:delivero_app/view/widget/forword_Icon.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
class Settingitem extends StatelessWidget {
  final Color bgcolor;
  final Color iconcolor;
final String title;
final String? value;
final IconData icon;
final Function() onTap;
  Settingitem({super.key, required this.bgcolor, required this.iconcolor, required this.title,  this.value, required this.icon, required this.onTap});
   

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
                value??"  ",
                //,
              style: TextStyle(fontSize: 14,color: Colors.grey),),
              SizedBox(
                width: 10,
              ),
              forwoed_Icon(onTap: onTap,),
    
            ],
          ),
        );
  }

 
  }