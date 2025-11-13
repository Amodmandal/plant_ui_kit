import 'dart:async';

import 'package:get/get.dart';
import 'package:getx_default/view/dashboard/dashboardscreen.dart';
import 'package:getx_default/view/login/loginscreen.dart';
import 'package:getx_default/view/signup/signupscreen.dart';

class SplashController extends GetxController {
  void goToNextPage() {
    Timer(const Duration(seconds: 2), () => Get.offAll(LoginScreen()));
  }

  @override
  void onInit() {
    goToNextPage();
    super.onInit();
  }
}
