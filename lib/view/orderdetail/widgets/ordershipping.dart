import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/orderdetailcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderShipping extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final OrderDetailController model = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Shipping Address",
          style: TextStyle(color: green, fontSize: 18),
        ),
        Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          elevation: 0,
          child: Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Gorden Ramos",
                  style: TextStyle(color: Colors.black, fontSize: 14),
                ),
                Text(
                  "Near Dharahara, Ratna park, Kathmandu",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                Text(
                  "+91-5469546841",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
