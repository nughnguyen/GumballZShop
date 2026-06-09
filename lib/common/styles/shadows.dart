import 'package:flutter/material.dart';
import 'package:gumballzshop/utils/constants/colors.dart';

class GShadowStyle {
  static final verticalProductShadow = BoxShadow(
    color: GColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  ); // BoxShadow

  static final horizontalProductShadow = BoxShadow(
    color: GColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  ); // BoxShadow
}