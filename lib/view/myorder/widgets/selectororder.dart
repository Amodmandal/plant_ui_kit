import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/myordercontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectorOrder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final MyOrderController model = Get.find();
    return Obx(
      () => Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    model.selected.value = 0;
                    model.onSelected();
                  },
                  child: Container(
                    color: model.selected.value == 0
                        ? green
                        : Colors.grey.shade200,
                    padding: const EdgeInsets.all(15.0),
                    child: Text(
                      "All",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                          color: model.selected.value == 0
                              ? Colors.white
                              : Colors.black),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    model.selected.value = 1;
                    model.onSelected();
                  },
                  child: Container(
                    color: model.selected.value == 1
                        ? green
                        : Colors.grey.shade200,
                    padding: const EdgeInsets.all(15.0),
                    child: Text(
                      "Pending",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 12,
                          color: model.selected.value == 1
                              ? Colors.white
                              : Colors.black),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    model.selected.value = 2;
                    model.onSelected();
                  },
                  child: Container(
                    color: model.selected.value == 2
                        ? green
                        : Colors.grey.shade200,
                    padding: const EdgeInsets.all(15.0),
                    child: Text(
                      "Completed",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 12,
                          color: model.selected.value == 2
                              ? Colors.white
                              : Colors.black),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
