import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/images/g_rounded_image.dart';
import 'package:gumballzshop/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:gumballzshop/common/widgets/texts/product_title_text.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

import '../../../../features/shop/screens/product_details/product_detail.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../styles/shadows.dart';
import '../../custom_shapes/containers/rounded_container.dart';
import '../../icon/g_circular_icon.dart';
import '../../texts/product_price_text.dart';

class GProductCardVertical extends StatelessWidget {
  const GProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    /// Container với viền đệm side paddings, màu sắc, bo góc radius và đổ bóng shadow.
    return GestureDetector(
      onTap: () => Get.to(() => const ProductDetailScreen()),
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [GShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(GSizes.productImageRadius),
          color: dark ? GColors.darkerGrey : GColors.white,
        ),
        child: Column(
          children: [
            ///Thumbnail, wishlist, discount
            GRoundedContainer(
              height: 180,
              padding: const EdgeInsets.all(GSizes.sm),
              backgroundColor: dark ? GColors.dark : GColors.light,
              child: Stack(
                children: [
                  ///Thumb
                  const GRoundedImage(
                    imageUrl: GImages.productImage1,
                    applyImageRadius: true,
                  ),

                  ///Sale tag
                  Positioned(
                    top: 12,
                    child: GRoundedContainer(
                      radius: GSizes.sm,
                      backgroundColor: GColors.secondary.withValues(alpha: 0.8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: GSizes.sm,
                        vertical: GSizes.xs,
                      ),
                      child: Text(
                        '25%',
                        style: Theme.of(
                          context
                        ).textTheme.labelLarge!.apply(color: GColors.black),
                      ),
                    ),
                  ),

                  ///Favourite
                  const Positioned(
                    top: 0,
                    right: 0,
                    child: GCircularIcon(
                      icon: Iconsax.heart5,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: GSizes.spaceBtwItems / 2),

            ///Detail
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: GSizes.sm),
              child: SizedBox(
                width: double.infinity,
              child:
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GProductTitleText(title: 'Green Nike Shoes hung dep traiiiiiiiiii', smallSize: true),
                  SizedBox(height: GSizes.spaceBtwItems / 2),
                  GBrandTitleWithVerifiedIcon(title: 'Nikes'),



                ],
              ),
              ),
            ),
            Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ///Price
                Padding(
                  padding: const EdgeInsets.only(left: GSizes.sm),
                  child: const GProductPriceText(price: '25.5'),
                ),
                ///Add to cart
                Container(
                  decoration: const BoxDecoration(
                      color: GColors.dark,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(GSizes.cardRadiusMd),
                        bottomRight: Radius.circular(GSizes.productImageRadius),
                      )
                  ),
                  child: const SizedBox(
                      width: GSizes.iconLg * 1.2,
                      height: GSizes.iconLg * 1.2,
                      child: Center(child: Icon(Iconsax.add, color: GColors.white))),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
