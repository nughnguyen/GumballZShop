import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class GTermsAndConditionCheckbox extends StatelessWidget {
  const GTermsAndConditionCheckbox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final dark = GHelperFunctions.isDarkMode(context);
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(value: true, onChanged: (value) {}),
        ),
        const SizedBox(width: GSizes.spaceBtwItems),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '${GTexts.iAgreeTo} ',
                style: Theme.of(context).textTheme.bodySmall,
              ),

              TextSpan(
                text: '${GTexts.privacyPolicy} ',
                style: Theme.of(context).textTheme.bodyMedium!
                    .apply(
                  color: dark
                      ? GColors.white
                      : GColors.primaryColor,
                  decoration: TextDecoration.underline,
                  decorationColor: dark
                      ? GColors.white
                      : GColors.primaryColor,
                ),
              ),
              TextSpan(
                text: '${GTexts.and} ',
                style: Theme.of(context).textTheme.bodySmall,
              ),

              TextSpan(
                text: GTexts.termsOfUse,
                style: Theme.of(context).textTheme.bodyMedium!
                    .apply(
                  color: dark
                      ? GColors.white
                      : GColors.primaryColor,
                  decoration: TextDecoration.underline,
                  decorationColor: dark
                      ? GColors.white
                      : GColors.primaryColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}