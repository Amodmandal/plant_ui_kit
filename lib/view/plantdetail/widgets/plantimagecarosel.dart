import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/plantdetailcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlantImageCarosel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final PlantDetailController model = Get.find();
    return Column(
      children: [
        SizedBox(
          height: 300,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(100),
                      topRight: Radius.circular(100)),
                  child: Container(
                    height: 180,
                    margin: const EdgeInsets.only(bottom: 10),
                    width: Get.size.width / 2 + 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          offset: const Offset(0, 1),
                          blurRadius: 10,
                          blurStyle: BlurStyle.outer,
                          color: green.withOpacity(.3),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(90),
                      topRight: Radius.circular(90)),
                  child: Container(
                    height: 165,
                    margin: const EdgeInsets.only(bottom: 10),
                    width: Get.size.width / 2 + 20,
                    color: Colors.grey.shade100,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(70),
                      topRight: Radius.circular(70)),
                  child: Container(
                    height: 140,
                    margin: const EdgeInsets.only(bottom: 10),
                    width: Get.size.width / 2-15,
                    color: Colors.grey.shade200,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(55),
                      topRight: Radius.circular(55)),
                  child: Container(
                    height: 120,
                    margin: const EdgeInsets.only(bottom: 10),
                    width: Get.size.width / 2-50,
                    color: Colors.white54,
                  ),
                ),
              ),
              PageView(
                controller: model.scrollController,
                children: [
                  Image.asset("assets/images/plant1.png"),
                  Image.asset("assets/images/plant2.png"),
                  Image.asset("assets/images/plant3.png"),
                  Image.asset("assets/images/plant4.png"),
                ],
              ),
            ],
          ),
        ),
        // Padding(
        //   padding: const EdgeInsets.all(15),
        //   child: SmoothPageIndicator(
        //     count: 4,
        //     effect: ScaleEffect(
        //         spacing: 8.0,
        //         radius: 4.0,
        //         dotWidth: 8.0,
        //         dotHeight: 8.0,
        //         paintStyle: PaintingStyle.fill,
        //         strokeWidth: 1,
        //         dotColor: Colors.grey.withOpacity(.5),
        //         activeDotColor: green),
        //     controller: model.scrollController,
        //     onDotClicked: (index) {
        //       model.scrollController.animateToPage(index,
        //           duration: const Duration(milliseconds: 500),
        //           curve: Curves.linear);
        //     },
        //   ),
        // ),
      ],
    );
  }
}
