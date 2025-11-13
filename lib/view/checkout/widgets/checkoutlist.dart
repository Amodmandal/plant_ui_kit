import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/checkoutcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckOutList extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    final CheckOutController model = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Summary (2)",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),),
        const SizedBox(height: 5,),
        ListView.separated(
          primary: false,
          shrinkWrap: true,
          itemCount: model.plantCartList.length,
          itemBuilder: (context, index) {
            final cart = model.plantCartList[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          cart.image,
                          width: 40,
                          height: 40,
                        ),
                      )),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                              cart.title,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Text("\$${cart.price}",
                                  style: const TextStyle(
                                      color: green,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(width: 5,),
                              Visibility(
                                visible: cart.discount == "0"?false:true,
                                child: Text("\$${cart.discount}",
                                    style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 15,
                                        decoration: TextDecoration.lineThrough,
                                        fontWeight: FontWeight.bold)),
                              ),
                              const Spacer(),
                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Text("Qty: "+cart.quantity),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return Divider(
              color: Colors.black12.withOpacity(.08),
            );
          },
        ),
        Divider(
          color: Colors.black12.withOpacity(.08),
        )
      ],
    );
  }

}