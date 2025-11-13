import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/orderdetailcontroller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timelines_plus/timelines_plus.dart';

class OrderStatus extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final OrderDetailController model = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Order Status",
          style: TextStyle(color: green, fontSize: 18),
        ),
        Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Timeline.tileBuilder(
              shrinkWrap: true,
              primary: false,
              theme: TimelineThemeData(
                nodePosition: 0,
              ),
              builder: TimelineTileBuilder.connected(
                contentsAlign: ContentsAlign.basic,
                indicatorBuilder: (context, index) {
                  final orderStatus = model.orderStatus[index];
                  return OutlinedDotIndicator(
                    color: orderStatus.status ? green : const Color(0xffe6e7e9),
                    backgroundColor: orderStatus.status
                        ? green.withOpacity(.8)
                        : const Color(0xffc2c5c9),
                    borderWidth: orderStatus.status ? 3.0 : 2.5,
                  );
                },
                connectorBuilder: (context, index, connectorType) {
                  var color = green;

                  return SolidLineConnector(
                    color: color,
                  );
                },
                contentsBuilder: (context, index) {
                  final orderStatus = model.orderStatus[index];
                  return Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          orderStatus.title,
                          style: const TextStyle(fontSize: 15),
                        ),
                        Visibility(
                            visible: orderStatus.status,
                            child: Text(
                              orderStatus.desc,
                              style: const TextStyle(fontSize: 12),
                            )),
                      ],
                    ),
                  );
                },
                itemCount: model.orderStatus.length,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
