import 'package:flutter/material.dart';

BoxDecoration backgroundDecoration() {
  return BoxDecoration(
      gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.grey.shade300,
      Colors.grey.shade300,
    ],
  ));
}
