import 'package:flutter/material.dart';

import '../../constants/colors.dart';

class GChipTheme {
  GChipTheme._();

  /// --- Cấu hình Chip Theme cho chế độ Sáng (Light Mode)
  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: GColors.grey.withValues(alpha: 0.4),
    labelStyle: const TextStyle(color: GColors.black),
    selectedColor: GColors.primaryColor,
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: GColors.white,
  ); // ChipThemeData

  /// --- Cấu hình Chip Theme cho chế độ Tối (Dark Mode)
  static ChipThemeData darkChipTheme = const ChipThemeData(
    disabledColor: GColors.darkerGrey,
    labelStyle: TextStyle(color: GColors.white),
    selectedColor: GColors.primaryColor,
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: GColors.white,
  ); // ChipThemeData
}