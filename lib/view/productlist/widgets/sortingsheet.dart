import 'package:getx_default/controller/plantlistingcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SortingSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final PlantListingController model = Get.find();
    return Obx(
      () => Padding(
        padding: const EdgeInsets.only(top: 20.0, left: 20, right: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Sort Plants",
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
                GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(Icons.close))
              ],
            ),
            SizedBox(
              height: 10,
            ),
            ListTile(
              onTap: () {
                model.sorting.value = 0;
              },
              contentPadding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              title: const Text("Popular plants"),
              trailing: model.sorting.value == 0
                  ? const Icon(Icons.check)
                  : const SizedBox.shrink(),
            ),
            const Divider(),
            ListTile(
              onTap: () {
                model.sorting.value = 1;
              },
              contentPadding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              title: const Text("Price: low to high"),
              trailing: model.sorting.value == 1
                  ? const Icon(Icons.check)
                  : const SizedBox.shrink(),
            ),
            const Divider(),
            ListTile(
              onTap: () {
                model.sorting.value = 2;
              },
              contentPadding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              title: const Text("Price: high to low"),
              trailing: model.sorting.value == 2
                  ? const Icon(Icons.check)
                  : const SizedBox.shrink(),
            ),
            const Divider(),
            ListTile(
              onTap: () {
                model.sorting.value = 3;
              },
              contentPadding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              title: const Text("Recent uploaded"),
              trailing: model.sorting.value == 3
                  ? const Icon(Icons.check)
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
