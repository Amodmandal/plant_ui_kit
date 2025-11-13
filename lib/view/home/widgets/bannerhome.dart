import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/homecontroller.dart';
import 'package:getx_default/view/plantdetail/plantdetailscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final HomeController model = Get.find();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 5),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 150,
              child: PageView.builder(
                controller: model.scrollController,
                itemCount: model.plantList.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final plant = model.plantList[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(PlantDetailScreen());
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                plant.category,
                                style: TextStyle(
                                    color: green, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                plant.title,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                              ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      backgroundColor: green),
                                  onPressed: () {},
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 15, vertical: 10),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.add,
                                          color: Colors.white,
                                        ),
                                        Text(
                                          "Add",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ],
                                    ),
                                  ))
                            ],
                          ),
                        ),
                        Expanded(child: Image.asset(plant.image))
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(
            width: 8,
          ),
          SmoothPageIndicator(
            count: model.plantList.length,
            axisDirection: Axis.vertical,
            effect: const ScaleEffect(
                spacing: 8.0,
                radius: 4.0,
                dotWidth: 8.0,
                dotHeight: 8.0,
                paintStyle: PaintingStyle.fill,
                strokeWidth: 1,
                dotColor: Colors.grey,
                activeDotColor: green),
            controller: model.scrollController,
            onDotClicked: (index) {
              model.scrollController.animateToPage(index,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.linear);
            },
          ),
        ],
      ),
    );
  }
}
