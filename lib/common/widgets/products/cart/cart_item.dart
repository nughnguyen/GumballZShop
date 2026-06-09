import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../images/g_rounded_image.dart';
import '../../texts/brand_title_text_with_verified_icon.dart';
import '../../texts/product_title_text.dart';
class GCartItem extends StatelessWidget {
  const GCartItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ///Image
        GRoundedImage(
          imageUrl: GImages.productImage1,
          width: 60,
          height: 60,
          padding: const EdgeInsets.all(GSizes.sm),
          backgroundColor: GHelperFunctions.isDarkMode(context)
              ? GColors.darkerGrey
              : GColors.light,
        ),
        const SizedBox(width: GSizes.spaceBtwItems),

        ///Title, Price, Size
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GBrandTitleWithVerifiedIcon(title: 'Nike'),
              Flexible(child: GProductTitleText(title: 'Black box shoe', maxLines: 1)),

              ///Attribute
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Color ',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: 'Green ',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    TextSpan(
                      text: 'Size ',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: '46 ',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}