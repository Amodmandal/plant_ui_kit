import 'package:getx_default/model/orderstatus.dart';
import 'package:get/get.dart';

class OrderDetailController extends GetxController {
  final orderStatus = [
    OrderStatus(1, "Order Confirmation", "Your order has been confirmed",
        status: true),
    OrderStatus(1, "Payment Pending", "Payment for the order has been verified",
        status: true),
    OrderStatus(
        2, "Processing", "Our delivery partner has collected your parcel",
        status: true),
    OrderStatus(2, "Shipping", "Your product has been shipped to the warehouse",
        status: true),
    OrderStatus(2, "Delivered",
        "Your product has been delivered to you on 3rd March 2024"),
  ];
}
