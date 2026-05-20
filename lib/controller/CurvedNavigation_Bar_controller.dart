import 'package:get/get.dart';

class CurvedNavigationBarcontroller extends GetxController{
  var selectedIndex=0.obs;
  var textvalue=0.obs;
  void ChangeIndex(int index){
    selectedIndex.value=index;
  }
  void increaseVlaue(){
    textvalue.value++;
  }
}