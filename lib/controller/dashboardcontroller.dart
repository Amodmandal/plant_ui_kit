import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  var selectedIndex = 0.obs;
  final pageController = PageController();

  @override
  void onReady() {
    pageController.jumpToPage(selectedIndex.value);
    super.onReady();
  }

  @override
  void onInit() {
    selectedIndex.value = Get.arguments != null ? Get.arguments["index"] : 0;
    super.onInit();
  }

  void onChangePage(int index){
    pageController.jumpToPage(index);
    selectedIndex.value = index;
  }
}
