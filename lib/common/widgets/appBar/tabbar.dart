import 'package:flutter/material.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

import '../../../utils/device/device_ultility.dart';

class GTabBar extends StatelessWidget implements PreferredSizeWidget {
  /// Nếu bạn muốn thêm màu nền cho các tab, bạn phải bọc chúng trong widget Material.
  /// Để làm được điều đó, chúng ta cần một [PreferredSize] Widget và đó là lý do lớp tùy chỉnh này được tạo ra kế thừa [PreferredSizeWidget].
  const GTabBar({super.key, required this.tabs});

  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return Material(
      color: dark ? GColors.black : GColors.white,
      child: TabBar(
        tabs: tabs,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicatorColor: GColors.primaryColor,
        labelColor: dark ? GColors.white : GColors.primaryColor,
        unselectedLabelColor: GColors.darkGrey,
      ), // TabBar
    ); // Material
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(GDeviceUtils.getAppBarHeight());


}