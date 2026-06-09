import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/icon/g_circular_icon.dart';

class GBottomAddToCart extends StatelessWidget {
  const GBottomAddToCart({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: GSizes.defaultSpace,
        vertical: GSizes.defaultSpace / 2,
      ),
      decoration: BoxDecoration(
        color: dark ? GColors.darkerGrey : GColors.light,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(GSizes.cardRadiusLg),
          topRight: Radius.circular(GSizes.cardRadiusLg),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// --- Khối chọn tăng/giảm số lượng sản phẩm
          Row(
            children: [
              const GCircularIcon(
                icon: Iconsax.minus,
                backgroundColor: GColors.darkGrey,
                width: 40,
                height: 40,
                color: GColors.white,
                onPressed: null, // Sẽ xử lý logic giảm số lượng sau
              ),
              const SizedBox(width: GSizes.spaceBtwItems),

              Text('1', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(width: GSizes.spaceBtwItems),

              const GCircularIcon(
                icon: Iconsax.add,
                backgroundColor: GColors.black,
                width: 40,
                height: 40,
                color: GColors.white,
                onPressed: null, // Sẽ xử lý logic tăng số lượng sau
              ),
            ],
          ),

          /// --- Nút bấm Thêm vào giỏ hàng (Add to Cart Button)
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(GSizes.md),
              backgroundColor: GColors.black,
              side: const BorderSide(color: GColors.black),
            ),
            child: const Text('Add to Cart'),
          ),
        ],
      ),
    ); // Container
  }
}