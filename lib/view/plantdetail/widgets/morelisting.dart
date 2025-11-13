import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/homecontroller.dart';
import 'package:getx_default/view/plantdetail/plantdetailscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MoreListing extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final HomeController model = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          "More from seller",
          style: TextStyle(
              color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 5,
        ),
        GridView.builder(
          primary: false,
          shrinkWrap: true,
          itemCount: model.plantMainList.length,
          itemBuilder: (context, index) {
            final plant = model.plantMainList[index];
            return GestureDetector(
              onTap: () {
                Get.to(PlantDetailScreen());
              },
              child: Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          Image.asset(
                            plant.image,
                            height: 120,
                            width: 150,
                          ),
                          Visibility(
                            visible: plant.isOnSale,
                            child: Chip(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                backgroundColor: green.withOpacity(.2),
                                shape: RoundedRectangleBorder(
                                    side: BorderSide(color: Colors.transparent),
                                    borderRadius: BorderRadius.circular(15)),
                                label: Text(
                                  "Sale",
                                  style: TextStyle(color: green),
                                )),
                          )
                        ],
                      ),
                      Spacer(),
                      Text(
                        plant.category,
                        style: const TextStyle(
                            color: green, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text(
                          plant.title,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            "\$${plant.price}",
                            style: const TextStyle(
                                color: green,
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Visibility(
                            visible: plant.discount == "0" ? false : true,
                            child: Text(
                              "\$${plant.discount}",
                              style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.lineThrough),
                            ),
                          ),
                          const Spacer(),
                          const Tooltip(
                              message: "Add",
                              child: Icon(
                                Icons.add,
                                size: 24,
                                color: green,
                              ))
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.0 / 3.1),
        ),
      ],
    );
  }
}
