import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';

class GRatingAndShare extends StatelessWidget {
  const GRatingAndShare({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ///Rating
        Row(
          children: [
            Icon(Iconsax.star5, color: Colors.amber, size: 24),
            SizedBox(width: GSizes.spaceBtwItems / 2),
            Text.rich(TextSpan(
                children: [
                  TextSpan(text: '4.5', style: Theme.of(context).textTheme.bodyLarge),
                  const TextSpan(text: ' (200 Reviews)'),
                ]
            ))
          ],
        ),


        ///Share button
        IconButton(onPressed: (){}, icon: const Icon(Icons.share, size: GSizes.iconMd))
      ],
    );
  }
}
