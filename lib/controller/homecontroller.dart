import 'package:getx_default/model/plant.dart';
import 'package:getx_default/model/plantcategory.dart';
import 'package:getx_default/model/planttype.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  PageController scrollController = PageController();

  final plantList = [
    Plant(1, "Indoor plants", "Large Majorty\nPlants",
        "assets/images/plant1.png", "25", ""),
    Plant(2, "Outdoor plants", "Humming Sea\nPlants",
        "assets/images/plant2.png", "15", ""),
    Plant(3, "Decor plants", "Manter Mole\nPlants", "assets/images/plant3.png",
        "50", ""),
    Plant(4, "Wild plants", "Tornic Tales\nPlants", "assets/images/plant4.png",
        "35", ""),
  ];

  final plantMainList = [
    Plant(1, "Indoor plants", "Large Majorty Plants",
        "assets/images/plant1.png", "25", "",discount: "20",isOnSale: true),
    Plant(2, "Outdoor plants", "Humming Sea Gul Plants",
        "assets/images/plant2.png", "15", ""),
    Plant(3, "Decor plants", "Manter Mole Inner Plants", "assets/images/plant3.png",
        "50", ""),
    Plant(4, "Wild plants", "Tornic Tales Outer Plants", "assets/images/plant4.png",
        "35", ""),
    Plant(5, "Indoor plants", "Large Majorty Plants",
        "assets/images/plant1.png", "25", "",discount: "20",isOnSale: true),
    Plant(6, "Outdoor plants", "Humming Sea Plants",
        "assets/images/plant2.png", "15", "",isOnSale: true),
    Plant(7, "Decor plants", "Manter Mole Inner Plants", "assets/images/plant3.png",
        "50", "",discount: "28"),
    Plant(8, "Wild plants", "Tornic Tales Outer Plants", "assets/images/plant4.png",
        "35", "",discount: "50",isOnSale: true),
  ];

  final categoryList = [
    PlantCategory(1, "Indoor plants", "assets/images/plant1.png"),
    PlantCategory(2, "Outdoor plants", "assets/images/plant2.png"),
    PlantCategory(3, "Decor plants", "assets/images/plant3.png"),
    PlantCategory(4, "Wild plants", "assets/images/plant4.png"),
  ];

  final typeList = [
    PlantType(1, "Tree", "assets/images/plant1.png"),
    PlantType(2, "Herbs", "assets/images/plant2.png"),
    PlantType(3, "Wild Vines", "assets/images/plant3.png"),
    PlantType(4, "Agricultural", "assets/images/plant4.png"),
  ];

  var selectedPlants = 0.obs;
}
