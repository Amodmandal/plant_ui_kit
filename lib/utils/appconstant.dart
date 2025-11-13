import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

const mainAppName = 'CN Flutter UI Kit';

const themeColor = "#a75eff";
const secondaryColor = "#393E46";
const variantColor = "#222831";

const fitnessColor = "#FF9800";
const projectColor = "#0047AB";
const feedColor = "#0047AB";
const filemanagerColor = "#FFBF00";
const astroColor = "#FF9800";

/* font sizes*/
const textSizeSmall = 12.0;
const textSizeSMedium = 14.0;
const textSizeMedium = 16.0;
const textSizeLargeMedium = 18.0;
const textSizeNormal = 20.0;
const textSizeLarge = 24.0;
const textSizeXLarge = 30.0;
const textSizeXXLarge = 35.0;

// Default App Language
const defaultLanguage = 'en';

//Google Sign In
const isGoogleSignedInOnPref = 'isGoogleSignedIn';
const USER_NAME = 'USER_NAME';
const USER_EMAIL = 'USER_EMAIL';
const USER_IMAGE = 'USER_IMAGE';

// Shared Pref
const appOpenCount = 'appOpenCount';

/// Linux - for linux, you have to change default window width in linux/my_application.cc
const applicationMaxWidth = 500.0;

const profileImage =
    'https://www.cobdoglaps.sa.edu.au/wp-content/uploads/2017/11/placeholder-profile.jpg';
const isDarkModeOnPref = 'isDarkModeOnPref';
const dateFormat = 'MMM dd, yyyy';

const appIcon = "assets/images/app_icon.png";

const product1 = "assets/images/product1.jpg";
const product2 = "assets/images/product2.jpg";
const product3 = "assets/images/product3.jpg";
const product4 = "assets/images/product4.jpg";
const product5 = "assets/images/product5.jpg";

const filemanager1 = "https://img.freepik.com/free-vector/text-files-concept-illustration_114360-4008.jpg?w=1380&t=st=1687409968~exp=1687410568~hmac=74f1a6d220262a3ab7a35206a369d8294363b6b342baf8c589cd7ca88fa5ca15";
const filemanager2 = "https://img.freepik.com/free-vector/file-bundle-concept-illustration_114360-2288.jpg?w=1380&t=st=1687410017~exp=1687410617~hmac=b42bbcaa350f6000aae394becdd2f4ee0ce710b77274eb011d51d815dc7fae3c";
const filemanager3 = "https://img.freepik.com/free-vector/concept-transfer-files-landing-page_52683-24895.jpg?w=1380&t=st=1687410033~exp=1687410633~hmac=5b7da8108d070f0ab96878ed4f646b9b8456a03ebd1bc31d5f8e670da0f4c29d";

const fitnessproduct1 = "https://images.pexels.com/photos/1153369/pexels-photo-1153369.jpeg?auto=compress&cs=tinysrgb&w=800";
const fitnessproduct2 = "https://images.unsplash.com/photo-1518611012118-696072aa579a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1770&q=80";
const fitnessproduct3 = "https://images.pexels.com/photos/1547248/pexels-photo-1547248.jpeg?auto=compress&cs=tinysrgb&w=800";
const fitnessproduct4 = "https://images.unsplash.com/photo-1662961154170-d2421e29f94b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8Zml0bmVzc3xlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=800&q=60";
const fitnessproduct5 = "https://images.unsplash.com/photo-1518611012118-696072aa579a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1770&q=80";
const fitnessproduct = "https://e7.pngegg.com/pngimages/24/88/png-clipart-woman-stretching-illustration-physical-fitness-physical-exercise-fitness-woman-template-angle.png";

const projectproduct1 = "https://images.unsplash.com/photo-1541888946425-d81bb19240f5?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1740&q=80";
const projectproduct2 = "https://images.unsplash.com/photo-1557804506-669a67965ba0?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1548&q=80";
const projectproduct3 = "https://images.unsplash.com/photo-1590402494756-10c265b9d736?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1740&q=80";
const projectproduct4 = "https://images.unsplash.com/photo-1556761175-b413da4baf72?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1548&q=80";
const projectproduct5 = "https://images.unsplash.com/photo-1491911923017-19f90d8d7f83?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=774&q=80";
const projectproduct = "https://images.unsplash.com/photo-1557754897-ca12c5049d83?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=774&q=80";

const google = "assets/images/google.png";
const facebook = "assets/images/facebook.png";
const apple = "assets/images/apple.png";

const error1 = "assets/images/error1.png";
const error2 = "assets/images/error2.png";
const error3 = "assets/images/error3.png";
const error4 = "assets/images/error4.png";

const payment1 = "assets/images/payment_1.png";
const payment2 = "assets/images/payment_2.png";
const payment3 = "assets/images/payment_3.png";
const payment4 = "assets/images/payment_4.png";
const payment5 = "assets/images/payment_5.png";
const payment6 = "assets/images/payment_6.png";
const payment7 = "assets/images/payment_7.png";
const payment8 = "assets/images/payment_8.png";
const payment9 = "assets/images/payment_9.png";
const payment10 = "assets/images/payment_10.png";

const paymentlottie1 = "assets/json/paymentlottie1.json";
const paymentlottie2 = "assets/json/paymentlottie2.json";
const paymentlottie3 = "assets/json/paymentlottie3.json";

const errorlottie3 = "assets/json/errorlottie1.json";

const bottom = "assets/images/bottom.png";
const top = "assets/images/top.jpg";

const card_icon = "assets/images/card_icon.png";

const LoremText =
    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Phasellus eget odio varius, blandit libero at, Fusce mollis sodales felis id convallis. Etiam pharetra pulvinar dolor in tincidunt';

const loremParagragh = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse tempus diam neque, quis commodo nibh suscipit eu. Fusce consectetur, turpis et porta tempor, odio ex venenatis diam, et rutrum orci massa et neque. Etiam imperdiet lectus tortor. Curabitur iaculis finibus ligula, rutrum dapibus quam molestie eu. Nam ultrices dictum nisl et venenatis. Sed a ipsum tellus. Morbi ac luctus enim. Phasellus placerat scelerisque erat, sit amet auctor diam malesuada in. Phasellus auctor nec justo ac blandit. Etiam vitae blandit risus. Integer est quam, porta sed libero varius, venenatis ultrices est. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Nam posuere viverra sapien eu tristique. Fusce aliquet at lorem quis eleifend. Donec ut vestibulum urna, vitae porttitor elit. Curabitur ipsum nisi, cursus nec sapien at, pretium dignissim metus. Phasellus aliquam tortor in dui efficitur, quis vulputate erat fermentum. Ut volutpat odio eget dui pellentesque volutpat. Aliquam accumsan id orci et porttitor. Nunc at elit blandit, vulputate tortor ut, tempor neque. Quisque neque est, blandit sit amet arcu et, dignissim dapibus ante. Fusce pellentesque neque non odio sagittis egestas eu at enim. Duis eu diam sit amet lectus faucibus mollis. Suspendisse scelerisque fermentum lacinia. Duis mi urna, ornare quis condimentum non, suscipit eget elit. Donec faucibus posuere ante, ac dignissim leo pellentesque in. Fusce aliquet, odio et condimentum ultrices, ipsum elit consequat dolor, sollicitudin bibendum ex libero eu mauris. Maecenas id congue metus. In id lacinia nunc. Nullam eu elit eget mi sodales condimentum. Vivamus ac purus ut tellus iaculis condimentum ultricies vel odio. Fusce laoreet eu dolor eget ullamcorper. Nam ac iaculis felis. Integer facilisis ipsum quis ex varius tincidunt quis at metus. Suspendisse dapibus finibus vestibulum. Nunc posuere, magna eu tristique auctor, magna dui bibendum orci, nec tristique velit ipsum in nunc. Morbi bibendum interdum eros eget ullamcorper. Proin in semper lacus. Suspendisse a sem vitae dolor dictum dignissim eget sed arcu. Fusce sodales ac arcu id accumsan. Proin tincidunt nec risus ac mattis. Integer ut elementum mi. Donec vel iaculis tortor, sagittis interdum augue. Maecenas eu lorem ac lectus tristique feugiat. Praesent eleifend, mi non interdum mollis, nisi orci consequat turpis, ornare luctus enim dui sit amet est. Donec eu ultricies orci. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Mauris facilisis mauris magna, id mollis quam efficitur id. Phasellus sapien turpis, tristique vitae sem quis, tempus tincidunt nisl. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Donec placerat sapien dictum leo condimentum, nec pellentesque libero blandit.';

final languageList = ['English','French','Nepali'];

//ecommerce file
const applogo = 'assets/icons/ecommerce logo.png';
const facebookIcon = 'assets/icons/facebookIcon.png';
const googleIcon = 'assets/icons/googleIcon.png';
const twiiterIcon = 'assets/icons/twitterIcon.png';
const profileImg = 'assets/images/dummy3.jpg';
const bannerImage = 'assets/images/bannerimage.png';
const clothIcon = 'assets/icons/cloth.png';
const medicalIcon = 'assets/icons/medical.png';
const gadgetIcon = 'assets/icons/gadget.png';
const plantIcon = 'assets/icons/planticon.png';
const comsmeticIcon = 'assets/icons/Cosmetic.png';
const plant3 = 'assets/images/plant2.png';
const plant4 = 'assets/images/plant1.png';
const headphone = 'assets/images/headphone.png';
const coat = 'assets/images/coat.png';
const stethscope = 'assets/images/Stethscope.png';
const banner1 = 'assets/images/flashsale1.png';
const banner2 = 'assets/images/flashsale1.png';
const banner3 = 'assets/images/flashsale3.png';
const banner4 = 'assets/images/banner4.jpg';
const men = 'assets/images/men.jpg';
const women = 'assets/images/women.jpg';
const clothing = 'assets/images/clothing.jpg';
const hoodies = 'assets/images/hoodies.jpg';
const jackets = 'assets/images/jacket.jpg';
const pants = 'assets/images/pants.jpg';
const shoes = 'assets/images/shoes.jpg';
const shorts = 'assets/images/shorts.jpg';
const tops = 'assets/images/tops.png';

const cashondelivery = 'assets/images/cash.png';
const creditcard = 'assets/images/creditcard.png';
const successful = 'assets/images/success.png';

const orderprocess = 'assets/icons/orderprocess.png';
const payement = 'assets/icons/payement.png';
const placeorderd = 'assets/icons/palceordered.png';
const readytopick = 'assets/icons/readytopick.png';

const furniture = 'assets/icons/furnitures.png';
const bed = 'assets/icons/bed.png';
const chair = 'assets/icons/chair.png';
const sofa = 'assets/icons/sofa.png';
const rack = 'assets/icons/storage rack.png';
const table = 'assets/icons/table.png';
const window = 'assets/icons/window.png';
const chairIcon = 'assets/icons/chairIcon.png';
const decor = 'assets/icons/decor.png';
const homedecoration = 'assets/images/decor.png';
const dinning = 'assets/icons/dinningIcon.png';
const dinningtable = 'assets/images/dinning table.png';
const lamp = 'assets/icons/lampIcon.png';
const lampimage = 'assets/images/lamp.png';
const mirror = 'assets/icons/mirror.png';
const mirrorimage = 'assets/images/mirrordecor.png';
const sofaIcon = 'assets/icons/sofaIcon.png';
const storage = 'assets/icons/storage.png';
const homedecor = 'assets/images/home.jpeg';
const officedecor = 'assets/images/office.jpeg';
const farmhousedecor = 'assets/images/farmhouse.jpeg';
const coupon = 'assets/images/coupon.png';
const mastercard = 'assets/images/mastercard.png';
const gpay = 'assets/images/google-pay.png';
const paypal = 'assets/images/paypal.png';
const visa = 'assets/images/visa.png';

const appThemeColor = Colors.orange;
const green = Color(0xff257925);
const red = Color(0xffde4b0b);
const darkred = Color(0xDAD21C3E);
const blue = Color(0xff2652ad);
const grey = Color(0xffd0d0d0);
const orange = Color(0xffcc9a8a);
const woodcolor = Color(0xffA1662F);
var cardColor = Color(0xfff9f9f9);

//fashioncolor
const titleColor = Color(0xff191a38);
const buttonColor = Color(0xffff7a45);
const bgColor = Color(0xfff5f6fa);
const favIconColor = Color(0xfffe6265);
const textColor = Color(0xff67737f);

//cosmetcicolor
var titleColorCosmetic = Color(0xff171717);
const buttonColorCosmetic = Color(0xff000000);
const bgColorCosmetic = Color(0xfffffff7);
const cardColorCosmetic = Color(0xffe9e5d9);
const favIconColorCosmetic = Color(0xff000000);
const textColorCosmetic = Color(0xff464441);

const largeTextSize = 16.0;
const textSize = 14.0;
const priceTextSize = 13.0;
const smallTextSize = 12.0;
const appbartextSize = 20.0;
const reviewTextSize = 10.0;
const textstyle = TextStyle(color: Colors.black, fontSize: 15);


extension ColorExtension on String {
  toColor() {
    var hexColor = this.replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF" + hexColor;
    }
    if (hexColor.length == 8) {
      return Color(int.parse("0x$hexColor"));
    }
  }
}

extension Inte on int {
  formattedInt() {
    final numberString = toString();
    final numberDigits = List.from(numberString.split(''));
    int index = numberDigits.length - 3;
    while (index > 0) {
      numberDigits.insert(index, ',');
      index -= 3;
    }
    return numberDigits.join();
  }
}

void showToast(String message){
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.grey,
      textColor: Colors.black,
      fontSize: 16.0
  );
}
