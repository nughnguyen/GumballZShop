import 'package:flutter/material.dart';

import 'package:gumballzshop/utils/constants/colors.dart';

class GSettingsMenuTile extends StatelessWidget {
  const GSettingsMenuTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    this.trailing,
    this.onTap, // Thêm thuộc tính onTap để xử lý sự kiện khi người dùng nhấn vào menu
  });

  final IconData icon;
  final String title, subTitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        size: 28,
        color: GColors.primaryColor,
      ), // Icon
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium,
      ), // Text
      subtitle: Text(
        subTitle,
        style: Theme.of(context).textTheme.labelMedium,
      ), // Text
      trailing: trailing,
      onTap: onTap, // Gán sự kiện nhấn vào ListTile
    ); // ListTile
  }
}