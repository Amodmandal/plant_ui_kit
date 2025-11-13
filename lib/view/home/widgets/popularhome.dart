import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/homecontroller.dart';
import 'package:getx_default/view/productlist/productlistingscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PopularHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final HomeController model = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Popular plants",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
            GestureDetector(
              onTap: () {
                Get.to(ProductListingScreen());
              },
              child: const Text(
                "View All",
                style: TextStyle(
                    color: green,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                    decoration: TextDecoration.underline),
              ),
            ),
          ],
        ),
        Container(
          height: 60,
          child: ListView.builder(
            itemCount: model.typeList.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final type = model.typeList[index];
              return Padding(
                  padding: const EdgeInsets.all(5),
                  child: Obx(
                    () => GestureDetector(
                      onTap: () {
                        model.selectedPlants.value = index;
                      },
                      child: Chip(
                          color: model.selectedPlants.value == index
                              ? const MaterialStatePropertyAll(green)
                              : const MaterialStatePropertyAll(Colors.white),
                          side: BorderSide.none,
                          label: Text(
                            type.title,
                            style: TextStyle(
                                color: model.selectedPlants.value == index
                                    ? Colors.white
                                    : green,
                                fontWeight: FontWeight.bold),
                          )),
                    ),
                  ));
            },
          ),
        )
      ],
    );
  }
}
