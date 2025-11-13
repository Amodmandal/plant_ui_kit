import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/plantdetailcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlantSize extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final PlantDetailController model = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Size",
          style: TextStyle(
              color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Container(
          height: 60,
          child: ListView.builder(
            itemCount: model.size.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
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
                            model.size[index],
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
        ),
      ],
    );
  }
}
