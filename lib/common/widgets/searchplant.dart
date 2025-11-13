import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/utils/borderradius.dart';
import 'package:flutter/material.dart';

class SearchPlant extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (e) {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          currentFocus.focusedChild?.unfocus();
        }
      },
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(width: 1, color: Colors.white),
              borderRadius: borderRadius()),
          focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(width: 1, color: Colors.white),
              borderRadius: borderRadius()),
          focusedErrorBorder: OutlineInputBorder(borderRadius: borderRadius()),
          errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(width: 1, color: Colors.white),
              borderRadius: borderRadius()),
          hintText: "Search",
          prefixIcon: Icon(Icons.search, color: green),
          hintStyle: const TextStyle(
            fontSize: textSize,
          ),
          fillColor: Colors.white,
          filled: true,
          labelStyle: const TextStyle(fontSize: textSize)),
      style: const TextStyle(color: Colors.black, fontSize: textSize),
    );
  }
}
