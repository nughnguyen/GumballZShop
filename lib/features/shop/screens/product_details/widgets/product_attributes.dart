import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:gumballzshop/common/widgets/texts/product_price_text.dart';
import 'package:gumballzshop/common/widgets/texts/product_title_text.dart';
import 'package:gumballzshop/common/widgets/texts/section_heading.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/chips/choice_chip.dart';

class GProductAttributes extends StatelessWidget {
  const GProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return Column(
      children: [

        /// -- 1. Hộp hiển thị giá và mô tả của biến thể được chọn (Selected Attribute Pricing & Description)
        GRoundedContainer(
          padding: const EdgeInsets.all(GSizes.md),
          backgroundColor: dark ? GColors.darkerGrey : GColors.grey,
          child: Column(
            children: [

              /// Khối Tiêu đề, Giá và Trạng thái kho (Title, Price and Stock Status)
              Row(
                children: [
                  const GSectionHeading(
                      title: 'Variation', showActionButton: false),
                  const SizedBox(width: GSizes.spaceBtwItems),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const GProductTitleText(
                              title: 'Price : ', smallSize: true),

                          /// Giá thực tế gốc (Actual Price - Gạch ngang)
                          Text(
                            '\$25',
                            style: Theme
                                .of(context)
                                .textTheme
                                .titleSmall!
                                .copyWith(decoration: TextDecoration
                                .lineThrough),
                          ),
                          const SizedBox(width: GSizes.spaceBtwItems),

                          /// Giá bán khuyến mãi (Sale Price)
                          const GProductPriceText(price: '20'),
                        ],
                      ),

                      /// Trạng thái kho của biến thể (Stock Status)
                      Row(
                        children: [
                          const GProductTitleText(
                              title: 'Stock : ', smallSize: true),
                          Text('In Stock', style: Theme
                              .of(context)
                              .textTheme
                              .titleMedium),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              // Row

              /// Mô tả chi tiết biến thể (Variation Description)
              const SizedBox(height: GSizes.spaceBtwItems / 2),
              const GProductTitleText(
                title: 'This is the description of the Product and it can go up to max 4 lines.',
                smallSize: true,
                maxLines: 4,
              ),
            ],
          ), // Column
        ),
        // GRoundedContainer
        const SizedBox(height: GSizes.spaceBtwItems),

        /// -- 2. Các thuộc tính để chọn lựa (Attributes Selection: Colors, Sizes...)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GSectionHeading(title: 'Colors', showActionButton: false),
            SizedBox(height: GSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                GChoiceChip(text: 'Green', selected: false, onSelected: (value){}),
                GChoiceChip(text: 'Blue', selected: true, onSelected: (value){}),
                GChoiceChip(text: 'Yellow', selected: false, onSelected: (value){}),
              ],
            )

          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GSectionHeading(title: 'Sizes', showActionButton: false),
            SizedBox(height: GSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
              GChoiceChip(text: 'S', selected: true, onSelected: (value){}),
              GChoiceChip(text: 'M', selected: false, onSelected: (value){}),
              GChoiceChip(text: 'L', selected: false, onSelected: (value){}),
            ],
            )


          ],
        ),

      ],
    ); // Column
  }
}

