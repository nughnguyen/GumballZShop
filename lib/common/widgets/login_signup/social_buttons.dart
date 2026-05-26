import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';

class GSocialButtons extends StatelessWidget {
  const GSocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(border: Border.all(color: GColors.grey), borderRadius: BorderRadius.circular(100)),
          child: IconButton(
            onPressed: () {},
            icon: const Image(
              width: GSizes.iconMd,
              height: GSizes.iconMd,
              image: AssetImage(GImages.google),
            ), // Image
          ), // IconButton
        ), // Container
        const SizedBox(width: GSizes.spaceBtwItems),
        Container(
          decoration: BoxDecoration(border: Border.all(color: GColors.grey), borderRadius: BorderRadius.circular(100)),
          child: IconButton(
            onPressed: () {},
            icon: const Image(
              width: GSizes.iconMd,
              height: GSizes.iconMd,
              image: AssetImage(GImages.facebook),
            ), // Image
          ), // IconButton
        ), // Container
      ],
    ); // Row
  }
}