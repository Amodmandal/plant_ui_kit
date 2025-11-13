import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/view/dashboard/dashboardscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConfirmOrder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/confirmation.png",
                height: 200,
              ),
              Text(
                "Your Order has been confirmed.",
                style: TextStyle(
                    color: green, fontWeight: FontWeight.bold, fontSize: 15),
              ),
              Text(
                "Order no: #A858A5896",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12),
              ),
              SizedBox(
                height: 15,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      elevation: 0,
                      backgroundColor: green),
                  onPressed: () {
                    Get.offAll(DashboardScreen(), arguments: {"index": 0});
                  },
                  child: Container(
                      padding: const EdgeInsets.all(15),
                      width: double.infinity,
                      child: const Center(
                          child: Text(
                        "Continue Shopping",
                        style: TextStyle(color: Colors.white),
                      )))),
              SizedBox(
                height: 10,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      elevation: 0,
                      backgroundColor: Colors.grey),
                  onPressed: () {
                    Get.offAll(DashboardScreen(), arguments: {"index": 2});
                  },
                  child: Container(
                      padding: const EdgeInsets.all(15),
                      width: double.infinity,
                      child: const Center(
                          child: Text(
                        "View Orders",
                        style: TextStyle(color: Colors.white),
                      ))))
            ],
          ),
        ),
      ),
    );
  }
}
