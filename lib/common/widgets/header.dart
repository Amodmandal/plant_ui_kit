
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_default/controller/dashboardcontroller.dart';

import '../../utils/AppConstant.dart';

class Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final DashboardController model = Get.find();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
      child: Row(
        children: [
          const Text.rich(TextSpan(
              text: 'Find Your\nFavorite ',
              style: TextStyle(fontSize: 20),
              children: <InlineSpan>[
                TextSpan(
                  text: 'Plants',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w900, color: green),
                ),
              ])),
          Image.asset(
            "assets/icons/plant.png",
            height: 60,
          ),
          const Spacer(),
          ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Container(
                color: green.withOpacity(.4),
                padding: const EdgeInsets.all(5.0),
                child: const Text(
                  "\$20.66",
                  style: TextStyle(color: Colors.white),
                ),
              )),
          const SizedBox(
            width: 5,
          ),
          GestureDetector(
            onTap: () {
              model.onChangePage(2);
            },
            child: const Icon(
              Icons.shopping_cart_rounded,
              color: green,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}
