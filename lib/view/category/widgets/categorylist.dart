import 'package:getx_default/controller/categorycontroller.dart';
import 'package:getx_default/view/productlist/productlistingscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
class CategoryList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final CategoryController model = Get.find();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: MasonryGridView.count(
        mainAxisSpacing: 20,
        shrinkWrap: true,
        primary: false,
        itemCount: model.categoryList.length,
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
                      textAlign: TextAlign.center,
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
        crossAxisCount: 2,
      ),
    );
  }
}
