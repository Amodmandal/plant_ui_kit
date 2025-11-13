import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/common/widgets/searchplant.dart';
import 'package:getx_default/controller/cartcontroller.dart';
import 'package:getx_default/view/cart/widgets/cartlist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Get.put(CartController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    children: [
                      SearchPlant(),
                      const SizedBox(
                        height: 10,
                      ),
                      CartList(),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              color: Colors.white,
              padding:
                  const EdgeInsets.symmetric(vertical: 5.0, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total",
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text(
                    "\$50.6",
                    style: TextStyle(
                        color: green,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          elevation: 0, backgroundColor: green),
                      onPressed: () {
                        model.onCartClicked();
                      },
                      child: const Text(
                        "Checkout",
                        style: TextStyle(color: Colors.white),
                      )),
                  const SizedBox(
                    width: 10,
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          elevation: 0, backgroundColor: Colors.redAccent),
                      onPressed: () {},
                      child: const Icon(
                        Icons.delete_forever,
                        color: Colors.white,
                      ))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
