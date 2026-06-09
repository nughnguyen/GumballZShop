import 'package:flutter/material.dart';

import '../../../../../common/widgets/appBar/appbar.dart';
import '../../../../../common/widgets/products/cart/cart_menu_icon.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/text_strings.dart';

class GHomeAppbar extends StatelessWidget {
  const GHomeAppbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            GTexts.homeAppbarTitle,
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: GColors.grey),
          ),
          Text(
            GTexts.homeAppbarSubTitle,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.apply(color: GColors.grey),
          ),
        ],
      ),

      actions: [
        GCartCounterIcon(
          onPressed: () {},
          iconColor: GColors.white,
          counterBgColor: GColors.black, counterTextColor: GColors.white
        ),
      ],
    );
  }
}