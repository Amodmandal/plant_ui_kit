
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../../../../utils/appconstant.dart';import 'package:get/get.dart';

import 'appconstant.dart';
import 'borderradius.dart';
import 'custombutton.dart';

void customDialogForReview(BuildContext context, VoidCallback confirmBtn) {
  Get.dialog(
    barrierDismissible: false,
    AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: borderRadius()),
      elevation: 0,
      title: const Text(
        'Rating',
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SizedBox(
        height: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Tap a star to set your rating..',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15),
            ),
            const SizedBox(
              height: 5,
            ),
            RatingBar.builder(
              initialRating: 4,
              minRating: 1,
              unratedColor: Colors.grey.shade400,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              itemSize: 30,
              itemPadding: const EdgeInsets.symmetric(horizontal: 0),
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: bgColor,
              ),
              onRatingUpdate: (rating) {},
            ),
          ],
        ),
      ),
      actionsOverflowButtonSpacing: 10,
      actions: [
        TextFormField(
          onTapOutside: (e) {
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus &&
                currentFocus.focusedChild != null) {
              currentFocus.focusedChild?.unfocus();
            }
          },
          keyboardType: TextInputType.name,
          controller: TextEditingController(),
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
              floatingLabelBehavior: FloatingLabelBehavior.never,
              filled: true,
              fillColor: Colors.grey.withOpacity(0.1),
              enabledBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(width: 0, color: Colors.transparent),
                  borderRadius: borderRadius()),
              focusedBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(width: 0, color: Colors.transparent),
                  borderRadius: borderRadius()),
              focusedErrorBorder:
                  OutlineInputBorder(borderRadius: borderRadius()),
              errorBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(width: 0, color: Colors.transparent),
                  borderRadius: borderRadius()),
              hintText: 'Write your reviews',
              hintStyle: const TextStyle(fontSize: 15)),
          style: const TextStyle(color: appThemeColor, fontSize: 15),
        ),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: borderRadius()),
                    backgroundColor: appThemeColor),
                child: Container(
                  width: double.infinity,
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: const Center(
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                onPressed: () {
                  Get.back();
                },
              ),
            ),
            const SizedBox(
              width: 5,
            ),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: borderRadius()),
                    backgroundColor: appThemeColor),
                onPressed: confirmBtn,
                child: Container(
                  width: double.infinity,
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: const Center(
                    child: Text(
                      "Submit",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

void dilaogBoxForEditAddress(BuildContext context, VoidCallback confirmBtn) {
  Get.dialog(
    barrierDismissible: false,
    AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: borderRadius()),
      elevation: 0,
      title: const Text(
        'Edit address',
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: largeTextSize),
      ),
      content: SizedBox(
        height: 100,
        child: TextFormField(
          maxLines: 3,
          onTapOutside: (e) {
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus &&
                currentFocus.focusedChild != null) {
              currentFocus.focusedChild?.unfocus();
            }
          },
          keyboardType: TextInputType.streetAddress,
          controller: TextEditingController(),
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
              floatingLabelBehavior: FloatingLabelBehavior.never,
              filled: true,
              fillColor: Colors.grey.withOpacity(0.1),
              enabledBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(width: 0, color: Colors.transparent),
                  borderRadius: borderRadius()),
              focusedBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(width: 0, color: Colors.transparent),
                  borderRadius: borderRadius()),
              focusedErrorBorder:
                  OutlineInputBorder(borderRadius: borderRadius()),
              errorBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(width: 0, color: Colors.transparent),
                  borderRadius: borderRadius()),
              hintText:
                  'Write your location, street address, house no and near by area....',
              hintStyle: const TextStyle(fontSize: 15, color: Colors.grey)),
          style: const TextStyle(color: Colors.black, fontSize: 15),
        ),
      ),
      actionsOverflowButtonSpacing: 10,
      actions: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: borderRadius()),
                    backgroundColor: woodcolor),
                child: Container(
                  width: double.infinity,
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: const Center(
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                onPressed: () {
                  Get.back();
                },
              ),
            ),
            const SizedBox(
              width: 5,
            ),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: borderRadius()),
                    backgroundColor: woodcolor),
                onPressed: confirmBtn,
                child: Container(
                  width: double.infinity,
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: const Center(
                    child: Text(
                      "Save",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

void customDialogBox(
    IconData icon, String title, String description, VoidCallback confirmBtn,
    {VoidCallback? cancelBtn,
    String cancelTitle = 'Cancel',
    String confirmBtnTitle = 'Okay'}) {
  Get.dialog(
    barrierDismissible: false,
    AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: borderRadius()),
      elevation: 0,
      title: Text(
        title,
        style: TextStyle(
            fontWeight: FontWeight.bold, color: Colors.black, fontSize: 18),
      ),
      content: Text(
        description,
        style: TextStyle(
            fontWeight: FontWeight.normal, fontSize: 14, color: Colors.black),
      ),
      titlePadding:
          const EdgeInsets.only(left: 25.0, top: 20, right: 25, bottom: 5),
      actionsAlignment: MainAxisAlignment.spaceBetween,
      contentPadding: const EdgeInsets.symmetric(horizontal: 25.0),
      actionsPadding:
          const EdgeInsets.only(left: 20.0, top: 15, right: 20, bottom: 15),
      actionsOverflowButtonSpacing: 0,
      actions: [
        Row(
          children: [
            if (cancelBtn != null)
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: SizedBox(
                    height: 40,
                    child: ElevatedButton(
                      onPressed: cancelBtn,
                      style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                              side: BorderSide(color: appThemeColor, width: 2),
                              borderRadius: borderRadius())),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Center(
                          child: Text(
                            cancelTitle,
                            style: TextStyle(
                                fontSize: textSize,
                                fontWeight: FontWeight.bold,
                                color: appThemeColor),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            if (cancelBtn != null)
              const SizedBox(
                width: 10,
              ),
            Expanded(
              child: SizedBox(
                  height: 40,
                  child: CustomButton(
                      color: appThemeColor,
                      text: confirmBtnTitle,
                      onPressed: confirmBtn)),
            ),
          ],
        ),
      ],
    ),
  );
}
