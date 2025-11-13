import 'dart:ui';

enum OrderStatus { pending, completed, cancelled, processing }

(String, Color) orderStatus(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      return ("Pending", const Color(0xffffc000));

    case OrderStatus.completed:
      return ("Completed", const Color(0xff33832a));

    case OrderStatus.cancelled:
      return ("Cancelled", const Color(0xffFF0000));

    case OrderStatus.processing:
      return ("Processing", const Color(0xffc5b61a));
  }
}

class Order {
  int id;
  String title;
  String rate;
  String image;
  String quantity;
  OrderStatus status;

  Order(this.id, this.title, this.rate, this.image, this.quantity, this.status);
}
