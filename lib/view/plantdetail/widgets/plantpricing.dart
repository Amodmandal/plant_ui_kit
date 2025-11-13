import 'package:getx_default/utils/AppConstant.dart';
import 'package:flutter/material.dart';

class PlantPricing extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Indoor Plant",
          style: TextStyle(
              color: green, fontSize: 12, fontWeight: FontWeight.bold),
        ),
        const Text(
          "Majroti Palm Plant",
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 10,
        ),
        Card(
          shape: RoundedRectangleBorder(
              side: BorderSide(color: green.withOpacity(.1)),
              borderRadius: BorderRadius.circular(20)),
          margin: EdgeInsets.zero,
          elevation: 0,
          child: const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Text(
                  "\$50.63",
                  style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.w800),
                ),
                Spacer(),
                Icon(Icons.remove),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "1",
                    style: TextStyle(fontSize: 15),
                  ),
                ),
                Icon(Icons.add),
              ],
            ),
          ),
        )
      ],
    );
  }
}
