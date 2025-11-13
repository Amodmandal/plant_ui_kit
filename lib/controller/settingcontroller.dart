import 'package:getx_default/view/checkout/checkoutscreen.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  void onCartClicked(){
    Get.to(CheckOutScreen(),transition: Transition.downToUp);
  }
}
