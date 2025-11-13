import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/plantdetailcontroller.dart';
import 'package:getx_default/view/plantdetail/widgets/morelisting.dart';
import 'package:getx_default/view/plantdetail/widgets/plantdescription.dart';
import 'package:getx_default/view/plantdetail/widgets/plantimagecarosel.dart';
import 'package:getx_default/view/plantdetail/widgets/plantpricing.dart';
import 'package:getx_default/view/plantdetail/widgets/plantsize.dart';
import 'package:getx_default/view/plantdetail/widgets/rateplant.dart';
import 'package:getx_default/view/plantdetail/widgets/sellertab.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlantDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(PlantDetailController());
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        title: const Text(
          "Large Plants",
          style: TextStyle(fontSize: 20),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  color: green.withOpacity(.4),
                  padding: const EdgeInsets.all(5.0),
                  child: const Text(
                    "\$20.66",
                    style: TextStyle(color: Colors.white),
                  ),
                )),
          ),
          GestureDetector(
            onTap: () {
              model.onCheckOut();
            },
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(
                Icons.shopping_cart_rounded,
                color: green,
                size: 28,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.grey.shade200,
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: green,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10))),
          onPressed: () {},
          child: const Padding(
            padding: EdgeInsets.all(15),
            child: Text("+ Add to Cart", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PlantImageCarosel(),
              PlantPricing(),
              const SizedBox(
                height: 10,
              ),
              PlantSize(),
              PlantDescription(),
              const SizedBox(
                height: 10,
              ),
              SellerTab(),
              const SizedBox(
                height: 15,
              ),
              RatePlant(),
              const SizedBox(
                height: 15,
              ),
              MoreListing()
            ],
          ),
        ),
      ),
    );
  }
}
