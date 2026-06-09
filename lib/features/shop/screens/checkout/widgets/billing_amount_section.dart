import 'package:flutter/material.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

class GBillingAmountSection extends StatelessWidget {
  const GBillingAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return Column(
      children: [
        ///SubTotal
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('SubTotal', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$25', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        const SizedBox(height: GSizes.spaceBtwItems / 2),

        ///Shipping Fee
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Shipping Fee', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$5', style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        const SizedBox(height: GSizes.spaceBtwItems / 2),

        ///Tax Fee
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Tax Fee', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$7', style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        const SizedBox(height: GSizes.spaceBtwItems / 2),

        ///Order Total
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Order Total', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$100', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: GSizes.spaceBtwItems / 2),
      ],
    ); // Column
  }
}