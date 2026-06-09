import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

class GSingleAddress extends StatelessWidget {
  const GSingleAddress({
    super.key,
    required this.selectedAddress,
  });

  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return GRoundedContainer(
      width: double.infinity,
      showBorder: true,
      backgroundColor: selectedAddress
          ? GColors.primaryColor.withValues(alpha: 0.5)
          : Colors.transparent,
      borderColor: selectedAddress
          ? Colors.transparent
          : dark
          ? GColors.darkerGrey
          : GColors.grey,
      margin: const EdgeInsets.only(bottom: GSizes.spaceBtwItems),
      padding: const EdgeInsets.all(GSizes.md),
      child: Stack(
        children: [
          /// --- Biểu tượng dấu Tích chọn (Check Icon) nằm ở góc trên bên phải nếu địa chỉ được chọn
          if (selectedAddress)
            Positioned(
              right: 5,
              top: 0,
              child: Icon(
                Iconsax.tick_circle5, // Icon dạng filled (đậm) để hiển thị rõ ràng
                color: dark ? GColors.light : GColors.dark,
                size: 20,
              ),
            ),

          /// --- Nội dung thông tin chi tiết của địa chỉ
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nguyễn Quốc Hưng',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: GSizes.sm / 2),

              const Text(
                '(+84) 317 8059528',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: GSizes.sm / 2),

              Text(
                'Củ Chi, Hồ Chí Minh, Vietnam',
                softWrap: true,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    ); // GRoundedContainer
  }
}