import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/common/widgets/settingitem.dart';
import 'package:getx_default/controller/settingcontroller.dart';
import 'package:getx_default/view/editaddress/editaddressscreen.dart';
import 'package:getx_default/view/editprofile/editprofilescreen.dart';
import 'package:getx_default/view/home/homescreen.dart';
import 'package:getx_default/view/myorder/myorderscreen.dart';
import 'package:getx_default/view/setting/widgets/headersetting.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:get/get.dart';

import '../../../../utils/alertbox.dart';

class SettingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(SettingController());
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        title: const Text(
          "Settings",
          style: TextStyle(fontSize: 20),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  color: green.withOpacity(.4),
                  padding: const EdgeInsets.all(5.0),
                  child: const Text(
                    "\$20.66",
                    style: TextStyle(color: Colors.white),
                  ),
                )),
          ),
          GestureDetector(
            onTap: () {
              model.onCartClicked();
            },
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(
                Icons.shopping_cart_rounded,
                color: green,
                size: 28,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderSetting(),
            const SizedBox(
              height: 10,
            ),
            const Card(
              elevation: 0,
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 15.0),
                child: IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              "Orders",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.normal),
                            ),
                            Text(
                              "105",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      VerticalDivider(
                        color: Colors.grey,
                        width: 1,
                        thickness: 1,
                        endIndent: 5,
                        indent: 5,
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              "Pending",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.normal),
                            ),
                            Text(
                              "3",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      VerticalDivider(
                        color: Colors.grey,
                        width: 1,
                        thickness: 1,
                        endIndent: 5,
                        indent: 5,
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              "Recieved",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.normal),
                            ),
                            Text(
                              "90",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 8),
                  child: Text(
                    "Account Settings",
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
                SettingItem("Edit Details", Icons.person, () {
                  Get.to(EditProfileScreen());
                }),
                const SizedBox(
                  height: 15,
                ),
                SettingItem("My Orders", Icons.shopping_cart, () {
                  Get.to(MyOrderScreen());
                }),
                const SizedBox(
                  height: 15,
                ),
                SettingItem("Edit Address", Icons.location_on_sharp, () {
                  Get.to(EditAddressScreen());
                }),
                const SizedBox(
                  height: 15,
                ),
                SettingItem("Log Out", Icons.logout, () {
                  customDialogBox(
                    cancelTitle: "Cancel",
                    confirmBtnTitle: "LogOut",
                    IconlyLight.logout,
                    "Logout",
                    "Are you sure want to logout?",
                    () {
                      Get.offAll( HomeScreen());
                      Get.back();
                    },
                    cancelBtn: () {
                      Get.back();
                    },
                  );
                }),
              ],
            )
          ],
        ),
      ),
    );
  }
}
