import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/common/widgets/planttextfield.dart';
import 'package:getx_default/controller/shippingcontroller.dart';
import 'package:getx_default/view/confirm/confirmorder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShippingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(ShippingController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        title: const Text(
          "Shipping & Payments",
          style: TextStyle(color: green, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Delivery Details",
                  style: TextStyle(
                      color: green, fontSize: 16, fontWeight: FontWeight.bold)),
              Card(
                margin: const EdgeInsets.symmetric(vertical: 10),
                elevation: 0,
                color: green.withOpacity(.1),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      PlantTextField("Name", TextInputType.name),
                      PlantTextField("Phone Number", TextInputType.phone),
                      PlantTextField("Email", TextInputType.emailAddress),
                      PlantTextField(
                          "Delivery Address", TextInputType.streetAddress),
                      PlantTextField(
                          "Landmark", TextInputType.streetAddress),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const Text("Payment Methods",
                  style: TextStyle(
                      color: green, fontSize: 16, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  const Text("Cash on Delivery"),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Obx(() => Switch(
                        activeColor: green,
                        value: model.paymentMethods.value,
                        onChanged: (value) {
                          model.paymentMethods.toggle();
                        },
                      ),
                    ),
                  ),
                  const Text("Card Payment"),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Obx(() => Visibility(
                  visible: model.paymentMethods.value,
                  child: const Text("Card Details",
                      style: TextStyle(
                          color: green, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              Obx(() => Visibility(
                  visible: model.paymentMethods.value,
                  child: Card(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    elevation: 0,
                    color: green.withOpacity(.1),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        children: [
                          PlantTextField("Card Number", TextInputType.number),
                          Row(
                            children: [
                              Expanded(
                                  child: PlantTextField(
                                      "MM/YY", TextInputType.datetime)),
                              const SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                  child: PlantTextField(
                                "CVV",
                                TextInputType.number,
                                isObscure: true,
                              )),
                            ],
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      elevation: 0,
                      backgroundColor: green),
                  onPressed: () {
                    Get.to(ConfirmOrder());
                  },
                  child: Container(
                      padding: const EdgeInsets.all(15),
                      width: double.infinity,
                      child: const Center(
                          child: Text(
                        "Confirm Order",
                        style: TextStyle(color: Colors.white),
                      ))))
            ],
          ),
        ),
      ),
    );
  }
}
