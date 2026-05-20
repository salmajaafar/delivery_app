import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

void showDoneDialig(dynamic context) => showDialog(
  barrierDismissible: false,
  /*
  barrierDismissible: false,
  لما تبي المستخدم ينتظر إجراء معين (مثلاً: نجاح عملية، تحميل بيانات مهمة).

أو لما تبي تمنع المستخدم من تجاهل رسالة تنبيه أو خطأ لازم يقرؤها.

*/
  context: context, 
  builder: (context)=>Dialog(
child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
Lottie.asset("assets/lottie/done.json",
repeat: false),
Text("Enjoy your order",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
const SizedBox(height: 16,)

  ],
),
));