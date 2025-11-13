import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/checkoutcontroller.dart';
import 'package:getx_default/view/checkout/widgets/checkoutlist.dart';
import 'package:getx_default/view/checkout/widgets/detailcheckout.dart';
import 'package:getx_default/view/checkout/widgets/vouchercheckout.dart';
import 'package:getx_default/view/shipping/shippingscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckOutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(CheckOutController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        title: const Text(
          "Checkout",
          style: TextStyle(color: green, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              CheckOutList(),
              VoucherCheckout(),
              DetailCheckout(),
              const SizedBox(
                height: 15,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      elevation: 0,
                      backgroundColor: green),
                  onPressed: () {
                    Get.to(ShippingScreen());
                  },
                  child: Container(
                      padding: const EdgeInsets.all(15),
                      width: double.infinity,
                      child: const Center(
                          child: Text(
                        "Checkout",
                        style: TextStyle(color: Colors.white),
                      ))))
            ],
          ),
        ),
      ),
    );
  }
}
