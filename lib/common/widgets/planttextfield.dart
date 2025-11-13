import 'package:getx_default/utils/AppConstant.dart';
import 'package:getx_default/utils/borderradius.dart';
import 'package:flutter/material.dart';

class PlantTextField extends StatelessWidget{
  final String label;
  final TextInputType textInput;
  final bool isObscure;

  PlantTextField(this.label, this.textInput,{this.isObscure = false});


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label,style: TextStyle(color: Colors.black,fontSize: 15),),
          SizedBox(height: 8,),
          TextFormField(
            onTapOutside: (e) {
              FocusScopeNode currentFocus = FocusScope.of(context);
              if (!currentFocus.hasPrimaryFocus &&
                  currentFocus.focusedChild != null) {
                currentFocus.focusedChild?.unfocus();
              }
            },
            obscureText: isObscure,
            keyboardType: textInput,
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
                hintText: label,
                hintStyle: const TextStyle(
                  fontSize: textSize,
                ),
                fillColor: Colors.white,
                filled: true,
                labelStyle: const TextStyle(fontSize: textSize)),
            style:
            const TextStyle(color: Colors.black, fontSize: textSize),
          ),
        ],
      ),
    );
  }

}