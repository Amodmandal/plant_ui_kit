import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/splashcontroller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(
                  'assets/images/plantbackground.png',
                ),
                fit: BoxFit.cover),
            gradient: RadialGradient(
              radius: .9,
              colors: [
                Colors.white,
                Colors.white,
              ],
            )),
        child: Center(
          child: Image.asset(
            "assets/images/plant_logo.png",
            height: 150,
          ),
        ),
      ),
    );
  }
}
