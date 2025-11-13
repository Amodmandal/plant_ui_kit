import 'package:getx_default/model/plantcart.dart';
import 'package:get/get.dart';

class CheckOutController extends GetxController {

  final plantCartList = [
    PlantCart(1, "Indoor plants", "Large Majorty Plants",
        "assets/images/plant1.png", "25", "",discount: "20",quantity: "1"),
    PlantCart(2, "Outdoor plants", "Humming Sea Gul Plants",
        "assets/images/plant2.png", "15", "",quantity: "1"),
  ];
}
