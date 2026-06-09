import 'package:flutter/material.dart';

import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class GBillingPaymentSection extends StatelessWidget {
  const GBillingPaymentSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        GSectionHeading(title: 'Payment Method', buttonTitle: 'Change', onPressed: () {}),
        const SizedBox(height: GSizes.spaceBtwItems / 2),
        Row(
          children: [
            GRoundedContainer(
              width: 60,
              height: 35,
              backgroundColor: dark ? GColors.light : GColors.white,
              padding: const EdgeInsets.all(GSizes.sm),
              child: const Image(image: AssetImage(GImages.paypal), fit: BoxFit.contain),
            ), // TRoundedContainer
            const SizedBox(width: GSizes.spaceBtwItems / 2),
            Text('Paypal', style: Theme.of(context).textTheme.bodyLarge),
          ],
        ) // Row
      ],
    ); // Column
  }
}