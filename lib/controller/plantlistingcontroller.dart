import 'package:getx_default/view/productlist/widgets/filtersheet.dart';
import 'package:getx_default/view/productlist/widgets/sortingsheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlantListingController extends GetxController {
  var isGrid = true.obs;
  var sorting = 0.obs;

  var maxValue = 1000.0.obs;
  var minValue = 100.0.obs;

  final locationController = TextEditingController();

  final filterCategories = [
    "Indoor",
    "Outdoor",
    "Air-purifying",
    "Flowers",
    "Herbs and Edible",
    "Cactus",
    "Decorative"
  ];

  final filterSize = [
    "Small",
    "Medium",
    "Large",
    "Extra-large",
  ];

  void onSortingClicked() {
    Get.bottomSheet(backgroundColor: Colors.white, SortingSheet());
  }

  void onFilterClicked() {
    Get.bottomSheet(
        backgroundColor: Colors.white,FilterSheet());
  }
}
