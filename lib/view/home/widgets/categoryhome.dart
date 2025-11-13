import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/homecontroller.dart';
import 'package:getx_default/view/productlist/productlistingscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final HomeController model = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Find plant by category",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
            Text(
              "View All",
              style: TextStyle(
                  color: green,
                  fontWeight: FontWeight.normal,
                  fontSize: 15,
                  decoration: TextDecoration.underline),
            ),
          ],
        ),
        Container(
          height: 180,
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: ListView.builder(
            itemCount: model.categoryList.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final category = model.categoryList[index];
              return GestureDetector(
                onTap: () {
                  Get.to(ProductListingScreen());
                },
                child: Card(
                  margin: const EdgeInsets.only(right: 15),
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          category.title,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                        Image.asset(
                          category.image,
                          height: 120,
                          width: 150,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
