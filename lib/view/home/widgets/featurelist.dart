import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/view/plantdetail/plantdetailscreen.dart';
import 'package:getx_default/view/productlist/productlistingscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeatureList extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Featured plants",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
            GestureDetector(
              onTap: () {
                Get.to(ProductListingScreen());
              },
              child: const Text(
                "View All",
                style: TextStyle(
                    color: green,
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                    decoration: TextDecoration.underline),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 90,
          child: ListView.builder(
            primary: false,
            shrinkWrap: true,
            itemCount: 10,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Get.to(PlantDetailScreen());
                },
                child: Card(
                  margin: const EdgeInsets.only(right: 15,top: 5),
                  elevation: 0,
                  child: Container(
                    width: 350,
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              "assets/images/plant1.png",
                              width: 60,
                              height: 60,
                            ),
                          ),
                        ),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding:
                                EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                    "Arabic Jasmine Plant Sapling",
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold)),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Row(
                                  children: [
                                    Text("\$25",
                                        style: TextStyle(
                                            color: green,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold)),
                                    SizedBox(width: 5,),
                                    Text("\$35",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            decoration: TextDecoration.lineThrough,
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                    SizedBox(width: 5,),
                                    Icon(Icons.star,color: Colors.orange,size: 15,),
                                    Text("4.5(200 Reviews)",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text("40% off",
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

}