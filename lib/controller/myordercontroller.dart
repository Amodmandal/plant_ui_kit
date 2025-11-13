import 'package:getx_default/model/order.dart';
import 'package:get/get.dart';

class MyOrderController extends GetxController {
  var selected = 0.obs;

  var filteredList = [].obs;

  final orderList = [
    Order(1, "Money Plant", "15", "assets/images/plant1.png", "3",
        OrderStatus.pending),
    Order(2, "Large Majorty Plant", "10", "assets/images/plant2.png", "1",
        OrderStatus.cancelled),
    Order(3, "Grover Plant", "8.2", "assets/images/plant3.png", "2",
        OrderStatus.completed),
    Order(4, "Tronic Outer Plant", "6.2", "assets/images/plant4.png", "9",
        OrderStatus.processing),
    Order(5, "Leaf pop Plant", "9.6", "assets/images/plant1.png", "30",
        OrderStatus.pending),
    Order(6, "Moist Outer Plant", "50.6", "assets/images/plant2.png", "13",
        OrderStatus.cancelled),
    Order(7, "Melarcar Plant", "70.35", "assets/images/plant3.png", "33",
        OrderStatus.completed),
    Order(8, "Panter Plant", "40.5", "assets/images/plant4.png", "34",
        OrderStatus.cancelled),
    Order(9, "Puff Duff Plant", "5.36", "assets/images/plant3.png", "32",
        OrderStatus.cancelled),
    Order(10, "Hunter Hill Plant", "23.98", "assets/images/plant1.png", "53",
        OrderStatus.processing),
  ];

  void onSelected(){
    if(selected.value == 2){
      filteredList.value = orderList.where((element) => element.status == OrderStatus.completed).toList();
    }else if(selected.value == 1){
      filteredList.value = orderList.where((element) => element.status == OrderStatus.pending || element.status == OrderStatus.processing).toList();
    }else{
      filteredList.value = orderList;
    }
  }

  @override
  void onReady() {
    onSelected();
    super.onReady();
  }
}
