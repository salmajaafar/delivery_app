import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScrollControllerX extends GetxController {
  var isScrolled = false.obs;
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(() {
      if (scrollController.position.pixels > 60) {
        isScrolled.value = true;
      } else {
        isScrolled.value = false;
      }
    }
    
    );
    update();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}

