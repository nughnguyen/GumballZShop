import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

import '../../icon/g_circular_icon.dart';

class GProductQuantityWithAddRemoveButton extends StatelessWidget {
  const GProductQuantityWithAddRemoveButton({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return Row(
      mainAxisSize: MainAxisSize.min, // Giúp bao bọc vừa khít cụm nút, không phình chiếm không gian hàng cha
      children: [
        /// 1. Nút giảm số lượng (Minus Button)
        GCircularIcon(
          icon: Iconsax.minus,
          width: 32,
          height: 32,
          size: GSizes.md,
          color: dark ? GColors.white : GColors.black,
          backgroundColor: dark ? GColors.darkerGrey : GColors.light,
          onPressed: () {}, // Sẽ truyền hàm xử lý logic giảm số lượng từ Controller sau
        ),
        const SizedBox(width: GSizes.spaceBtwItems),

        /// 2. Văn bản hiển thị số lượng hiện tại (Quantity Text)
        Text(
          '2',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(width: GSizes.spaceBtwItems),

        /// 3. Nút tăng số lượng (Add Button)
        GCircularIcon(
          icon: Iconsax.add,
          width: 32,
          height: 32,
          size: GSizes.md,
          color: GColors.white,
          backgroundColor: GColors.primaryColor,
          onPressed: () {}, // Sẽ truyền hàm xử lý logic tăng số lượng từ Controller sau
        ),
      ],
    ); // Row
  }
}