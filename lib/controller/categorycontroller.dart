import 'package:getx_default/model/plantcategory.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {

  final categoryList = [
    PlantCategory(1, "Indoor Plants", "assets/images/plant1.png"),
    PlantCategory(2, "Outdoor Plants", "assets/images/plant2.png"),
    PlantCategory(3, "Decor Plants", "assets/images/plant3.png"),
    PlantCategory(4, "Air purifying Plants", "assets/images/plant4.png"),
    PlantCategory(5, "Aromatic Plants", "assets/images/plant1.png"),
    PlantCategory(6, "Cacti And Succu Plants", "assets/images/plant2.png"),
    PlantCategory(7, "Flowering Plants", "assets/images/plant3.png"),
    PlantCategory(8, "Pet Friendly Plants", "assets/images/plant4.png"),
    PlantCategory(9, "Vastu Plants", "assets/images/plant1.png"),
  ];
}
