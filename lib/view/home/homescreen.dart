import 'package:getx_default/controller/homecontroller.dart';
import 'package:getx_default/view/home/widgets/bannerhome.dart';
import 'package:getx_default/view/home/widgets/categoryhome.dart';
import 'package:getx_default/view/home/widgets/featurelist.dart';
import 'package:getx_default/view/home/widgets/listinghome.dart';
import 'package:getx_default/view/home/widgets/offerlist.dart';
import 'package:getx_default/view/home/widgets/popularhome.dart';
import 'package:getx_default/common/widgets/searchplant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(HomeController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchPlant(),
                const SizedBox(height: 5,),
                BannerHome(),
                const SizedBox(height: 5,),
                CategoryHome(),
                const SizedBox(height: 5,),
                FeatureList(),
                const SizedBox(height: 15,),
                OfferList(),
                const SizedBox(height: 15,),
                PopularHome(),
                ListingHome()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
