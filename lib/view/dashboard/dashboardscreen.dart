
import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/common/widgets/header.dart';
import 'package:getx_default/controller/dashboardcontroller.dart';
import 'package:getx_default/view/cart/cartscreen.dart';
import 'package:getx_default/view/category/categoryscreen.dart';
import 'package:getx_default/view/home/homescreen.dart';
import 'package:getx_default/view/setting/settingscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(DashboardController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      bottomNavigationBar: Obx(
        () => BottomNavyBar(
          selectedIndex: model.selectedIndex.value,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          showElevation: false,
          animationDuration: const Duration(milliseconds: 300),
          onItemSelected: (index) {
            model.onChangePage(index);
          },
          items: [
            BottomNavyBarItem(
              textAlign: TextAlign.center,
              icon: const Icon(Icons.home_filled),
              title: const Text('Home'),
              activeColor: green,
            ),
            BottomNavyBarItem(
              textAlign: TextAlign.center,
              icon: const Icon(Icons.apps),
              title: const Text('Categories'),
              activeColor: green,
            ),
            BottomNavyBarItem(
              textAlign: TextAlign.center,
              icon: const Icon(Icons.shopping_bag_rounded),
              title: const Text('My Cart'),
              activeColor: green,
            ),
            BottomNavyBarItem(
              textAlign: TextAlign.center,
              icon: const Icon(Icons.settings),
              title: const Text('Settings'),
              activeColor: green,
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Obx(
          () => Column(
            children: [
              model.selectedIndex.value != 3
                  ? Header()
                  : const SizedBox.shrink(),
              Expanded(
                child: PageView(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: model.pageController,
                  children: [
                    HomeScreen(),
                    CategoryScreen(),
                    CartScreen(),
                    SettingScreen(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
