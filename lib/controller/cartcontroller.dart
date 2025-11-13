import 'package:getx_default/model/plantcart.dart';
import 'package:getx_default/view/checkout/checkoutscreen.dart';
import 'package:get/get.dart';

class CartController extends GetxController {

  final plantCartList = [
    PlantCart(1, "Indoor plants", "Large Majorty Plants",
        "assets/images/plant1.png", "25", "",discount: "20",quantity: "1"),
    PlantCart(2, "Outdoor plants", "Humming Sea Gul Plants",
        "assets/images/plant2.png", "15", "",quantity: "1"),
    PlantCart(3, "Decor plants", "Manter Mole Inner Plants", "assets/images/plant3.png",
        "50", "",quantity: "1"),
    PlantCart(4, "Wild plants", "Tornic Tales Outer Plants", "assets/images/plant4.png",
        "35", "",quantity: "1"),
    PlantCart(5, "Indoor plants", "Large Majorty Plants",
        "assets/images/plant1.png", "25", "",discount: "20",quantity: "1"),
    PlantCart(6, "Outdoor plants", "Humming Sea Plants",
        "assets/images/plant2.png", "15", "",quantity: "1"),
    PlantCart(7, "Decor plants", "Manter Mole Inner Plants", "assets/images/plant3.png",
        "50", "",discount: "28"),
    PlantCart(8, "Wild plants", "Tornic Tales Outer Plants", "assets/images/plant4.png",
        "35", "",discount: "50"),
  ];

  void onCartClicked(){
    Get.to(CheckOutScreen(),transition: Transition.downToUp);
  }
}
