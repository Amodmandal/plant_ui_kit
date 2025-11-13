import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/utils/borderradius.dart';
import 'package:flutter/material.dart';

class VoucherCheckout extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: TextFormField(
          onTapOutside: (e) {
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus &&
                currentFocus.focusedChild != null) {
              currentFocus.focusedChild?.unfocus();
            }
          },
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 18),
              enabledBorder: OutlineInputBorder(
                  borderSide:
                  const BorderSide(width: 1, color: Colors.white),
                  borderRadius: borderRadius()),
              focusedBorder: OutlineInputBorder(
                  borderSide:
                  const BorderSide(width: 1, color: Colors.white),
                  borderRadius: borderRadius()),
              focusedErrorBorder:
              OutlineInputBorder(borderRadius: borderRadius()),
              errorBorder: OutlineInputBorder(
                  borderSide:
                  const BorderSide(width: 1, color: Colors.white),
                  borderRadius: borderRadius()),
              hintText: "Enter Voucher",
              prefixIcon:
              const Icon(Icons.card_giftcard, color: Colors.grey),
              suffixIcon: const Icon(Icons.arrow_circle_right,
                  color: Colors.grey),
              hintStyle: const TextStyle(
                fontSize: textSize,
              ),
              fillColor: Colors.white,
              filled: true,
              labelStyle: const TextStyle(fontSize: textSize)),
          style:
          const TextStyle(color: Colors.black, fontSize: textSize),
        ),
      );
  }

}