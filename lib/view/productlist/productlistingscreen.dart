import 'package:getx_default/common/widgets/searchplant.dart';
import 'package:getx_default/controller/plantlistingcontroller.dart';
import 'package:getx_default/view/productlist/widgets/productgrid.dart';
import 'package:getx_default/view/productlist/widgets/productlist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductListingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(PlantListingController());
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        title: const Text(
          "Plant List",
          style: TextStyle(fontSize: 20),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              model.onFilterClicked();
            },
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Padding(
                padding: EdgeInsets.only(left: 10.0),
                child: Icon(Icons.filter_list_outlined),
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: SearchPlant()),
                GestureDetector(
                  onTap: () {
                    model.onSortingClicked();
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Padding(
                      padding: EdgeInsets.only(left: 10.0),
                      child: Icon(Icons.sort),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    model.isGrid.toggle();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Obx(
                      () => Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Icon(model.isGrid.value
                            ? Icons.grid_view_outlined
                            : Icons.format_list_bulleted),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Obx(() => Expanded(
                child: model.isGrid.value ? ProductGrid() : ProductList())),
          ],
        ),
      ),
    );
  }
}
