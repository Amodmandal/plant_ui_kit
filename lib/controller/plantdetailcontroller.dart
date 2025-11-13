import 'package:getx_default/view/checkout/checkoutscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlantDetailController extends GetxController {
  PageController scrollController = PageController();
  var selectedPlants = 0.obs;

  final size = ["Small","Medium","Large","Extra-Large"];

  void onCheckOut(){
    Get.to(CheckOutScreen());
  }
}
