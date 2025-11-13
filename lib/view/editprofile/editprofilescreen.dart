import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/common/widgets/planttextfield.dart';
import 'package:getx_default/view/confirm/confirmorder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        title: const Text(
          "Edit Details",
          style: TextStyle(color: green, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    child: Image.network(
                      "https://avatars.githubusercontent.com/u/34837467?v=4",
                      width: 100,
                      height: 100,
                    )),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(
                            10)),
                          elevation: 0, backgroundColor: green),
                      onPressed: () {},
                      child: const Text(
                        "Update photo",
                        style: TextStyle(color: Colors.white),
                      )),
                ),
              ),
              const Text("Edit Profile",
                  style: TextStyle(
                      color: green, fontSize: 16, fontWeight: FontWeight.bold)),
              Card(
                margin: const EdgeInsets.symmetric(vertical: 10),
                elevation: 0,
                color: green.withOpacity(.1),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      PlantTextField("Name", TextInputType.name),
                      PlantTextField("Phone Number", TextInputType.phone),
                      PlantTextField("Email", TextInputType.emailAddress),
                      PlantTextField(
                          "Date of Birth", TextInputType.streetAddress),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      elevation: 0,
                      backgroundColor: green),
                  onPressed: () {
                    Get.to(ConfirmOrder());
                  },
                  child: Container(
                      padding: const EdgeInsets.all(15),
                      width: double.infinity,
                      child: const Center(
                          child: Text(
                        "Save Changes",
                        style: TextStyle(color: Colors.white),
                      ))))
            ],
          ),
        ),
      ),
    );
  }
}
