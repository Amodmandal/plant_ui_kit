import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/controller/myordercontroller.dart';
import 'package:getx_default/model/order.dart';
import 'package:getx_default/view/orderdetail/orderdetailscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectedList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final MyOrderController model = Get.find();
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Obx(
          () => ListView.separated(
            primary: false,
            shrinkWrap: true,
            itemCount: model.filteredList.length,
            itemBuilder: (context, index) {
              final order = model.filteredList[index];
              var (status, statusColor) = orderStatus(order.status);
              return GestureDetector(
                onTap: () {
                  Get.to(OrderDetailScreen());
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Card(
                          elevation: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              order.image,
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
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(order.title,
                                        style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold)),
                                  ),
                                  Card(
                                    color: statusColor,
                                    elevation: 0,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(status,
                                          style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Text("\$${order.rate}",
                                      style: const TextStyle(
                                          color: green,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold)),
                                  const Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Text("Qty: " + order.quantity),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return Divider(
                color: Colors.black12.withOpacity(.08),
              );
            },
          ),
        ),
      ),
    );
  }
}
