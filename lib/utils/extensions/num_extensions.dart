import 'package:flutter/material.dart';

extension NumExtensions on num {
  BorderRadius toRadius() {
    return BorderRadius.circular(toDouble());
  }

  RoundedRectangleBorder toRoundedRectRadius() {
    return RoundedRectangleBorder(borderRadius: toRadius());
  }
}