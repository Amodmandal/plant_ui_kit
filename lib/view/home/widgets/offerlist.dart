import 'package:getx_default/view/productlist/productlistingscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OfferList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Offers for you",
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        SizedBox(
          height: 200,
          width: Get.size.width,
          child: ListView.builder(
            primary: false,
            shrinkWrap: true,
            itemCount: 10,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Get.to(ProductListingScreen());
                },
                child: Container(
                  margin: EdgeInsets.only(right: 20, top: 5),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      "https://images.contentstack.io/v3/assets/bltdd99f24e8a94d536/bltaed31837aa32b070/65978984bb2e103003011c50/promo-codes-plant-sale-holiday-v2.jpg",
                      fit: BoxFit.cover,
                      width: Get.size.width - 50,
                      height: 150,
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
