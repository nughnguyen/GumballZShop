import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../images/g_circular_image.dart';
class GUserProfileTile extends StatelessWidget {
  const GUserProfileTile({
    super.key, required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: GCircularImage(
        image: GImages.user,
        height: 50,
        width: 50,
        padding: 0,
      ),
      title: Text('Nguyễn Quốc Hưng', style: Theme.of(context).textTheme.headlineSmall!.apply(color: GColors.white)),
      subtitle: Text('hungnq.august@gmail.com', style: Theme.of(context).textTheme.bodyMedium!.apply(color: GColors.white)),
      trailing: IconButton(onPressed: onPressed, icon: const Icon(Iconsax.edit, color: GColors.white)),
    );
  }
}