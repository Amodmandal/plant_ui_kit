import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/orderdetailcontroller.dart';
import 'package:getx_default/view/orderdetail/widgets/ordershipping.dart';
import 'package:getx_default/view/orderdetail/widgets/orderstatus.dart';
import 'package:getx_default/view/orderdetail/widgets/ordersummary.dart';
import 'package:getx_default/view/orderdetail/widgets/ordertotalsummary.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(OrderDetailController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        title: const Text(
          "#UI4654564646",
          style: TextStyle(color: green, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              OrderSummary(),
              OrderStatus(),
              const SizedBox(height: 10,),
              OrderShipping(),
              const SizedBox(height: 10,),
              OrderTotalSummary(),
            ],
          ),
        ),
      ),
    );
  }
}
