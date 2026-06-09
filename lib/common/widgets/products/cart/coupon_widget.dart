import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

class GCouponCode extends StatelessWidget {
  const GCouponCode({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return GRoundedContainer(
      showBorder: true,
      backgroundColor: dark ? GColors.dark : GColors.white,
      padding: const EdgeInsets.only(
        top: GSizes.sm,
        bottom: GSizes.sm,
        right: GSizes.sm,
        left: GSizes.md,
      ),
      child: Row(
        children: [
          /// --- 1. Ô nhập liệu văn bản Mã giảm giá (TextField)
          Flexible(
            child: TextFormField(
              decoration: const InputDecoration(
                hintText: 'Have a promo code? Enter here',
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
            ),
          ),

          /// --- 2. Nút bấm Áp dụng mã (Apply Button)
          SizedBox(
            width: 80,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                foregroundColor: dark ? GColors.white.withOpacity(0.5) : GColors.dark.withOpacity(0.5),
                backgroundColor: GColors.grey.withOpacity(0.2),
                side: BorderSide(color: GColors.grey.withOpacity(0.1)),
              ),
              child: const Text('Apply'),
            ),
          ),
        ],
      ), // Row
    ); // GRoundedContainer
  }
}