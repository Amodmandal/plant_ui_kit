import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/myordercontroller.dart';
import 'package:getx_default/view/myorder/widgets/selectedlist.dart';
import 'package:getx_default/view/myorder/widgets/selectororder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrderScreen extends StatelessWidget {
  const MyOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Get.put(MyOrderController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        title: const Text(
          "My Orders",
          style: TextStyle(color: green, fontSize: 20),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20),
        child: Column(
          children: [
            SelectorOrder(),
            SelectedList()
          ],
        ),
      ),
    );
  }
}
