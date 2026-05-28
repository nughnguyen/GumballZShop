import 'package:flutter/material.dart';

import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class GLoginHeader extends StatelessWidget {
  const GLoginHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(
          height: 150,
          image: AssetImage(dark ? GImages.titleAppLogo : GImages.titleAppLogo),
        ), // Image
        Text(GTexts.loginTitle, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: GSizes.sm),
        Text(GTexts.loginSubTitle, style: Theme.of(context).textTheme.bodyMedium),
      ],
    ); // Column
  }
}