class Plant {
  int id;
  String category;
  String title;
  String image;
  String price;
  String desc;
  String discount;
  bool isOnSale;

  Plant(this.id, this.category, this.title, this.image, this.price, this.desc,
      {this.discount = "0", this.isOnSale = false});
}
