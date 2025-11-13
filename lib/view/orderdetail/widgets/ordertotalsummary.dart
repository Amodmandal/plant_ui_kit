import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/orderdetailcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderTotalSummary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final OrderDetailController model = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Total Summary",
          style: TextStyle(color: green, fontSize: 18),
        ),
        Card(
          margin: EdgeInsets.symmetric(vertical: 5),
          elevation: 0,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20.0),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Sub-Total :",
                      style: TextStyle(color: Colors.black, fontSize: 14),
                    ),
                    Text(
                      "\$25.33",
                      style: TextStyle(color: Colors.black, fontSize: 14),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Delivery :",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    Text(
                      "\$2.67",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total :",
                      style: TextStyle(color: Colors.black, fontSize: 15,fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "\$28",
                      style: TextStyle(color: Colors.black, fontSize: 15,fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
