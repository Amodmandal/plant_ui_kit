import 'package:getx_default/controller/categorycontroller.dart';
import 'package:getx_default/view/category/widgets/categorylist.dart';
import 'package:getx_default/common/widgets/searchplant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(CategoryController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                SearchPlant(),
                CategoryList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
