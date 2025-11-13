import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/common/widgets/custom_filter_chip.dart';
import 'package:getx_default/controller/plantlistingcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final PlantListingController model = Get.find();
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(15),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Center(
                    child: Text(
                  "Filter",
                  style: TextStyle(color: Colors.black, fontSize: 20),
                )),
                IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const Icon(Icons.close),
                  color: Colors.black,
                )
              ],
            ),
            const Text(
              "Size",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5.0, bottom: 8),
              child: Wrap(
                spacing: 2,
                children: List.generate(
                  model.filterSize.length,
                  (index) {
                    return CustomFilterClip(model.filterSize[index]);
                  },
                ),
              ),
            ),
            const Text(
              "Type",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5.0, bottom: 8),
              child: Wrap(
                spacing: 2,
                children: List.generate(
                  model.filterCategories.length,
                  (index) {
                    return CustomFilterClip(model.filterCategories[index]);
                  },
                ),
              ),
            ),
            const Text(
              "Price",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            Obx(
              () => RangeSlider(
                  inactiveColor: Colors.grey,
                  activeColor: green,
                  values:
                      RangeValues(model.minValue.value, model.maxValue.value),
                  min: 0,
                  max: 10000,
                  onChanged: (RangeValues values) {
                    model.minValue.value = values.start;
                    model.maxValue.value = values.end;
                  }),
            ),
            Obx(
              () => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$${model.minValue.value.toInt()}",
                      style: const TextStyle(color: Colors.black, fontSize: 18),
                    ),
                    Text(
                      "\$${model.maxValue.value.toInt()}",
                      style: const TextStyle(color: Colors.black, fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 10, bottom: 5),
              child: Text(
                "Tags",
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
            ),
            TextFormField(
              controller: model.locationController,
              style: const TextStyle(color: Colors.white),
              validator: (value) {
                return null;
              },
              keyboardType: TextInputType.text,
              onTapOutside: (PointerDownEvent event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              cursorColor: Colors.white,
              decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  hintText: "e.g Huge",
                  hintStyle: const TextStyle(color: Colors.black54),
                  filled: true,
                  suffixIcon: const Icon(
                    Icons.tag,
                    size: 20,
                    color: Colors.black54,
                  ),
                  fillColor: Colors.grey.shade200,
                  enabledBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Colors.white.withOpacity(.5)),
                      borderRadius: BorderRadius.circular(20)),
                  focusedBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Colors.grey.withOpacity(.5)),
                      borderRadius: BorderRadius.circular(20)),
                  border: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Colors.grey.withOpacity(.5)),
                      borderRadius: BorderRadius.circular(20)),
                  errorBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: Colors.grey.withOpacity(.5)),
                      borderRadius: BorderRadius.circular(20))),
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: green),
                      onPressed: () {
                        Get.back();
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(15),
                        child: Text("Filter",
                            style: TextStyle(color: Colors.white)),
                      )),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white),
                      onPressed: () {
                        Get.back();
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(15),
                        child: Text("Reset", style: TextStyle(color: green)),
                      )),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
