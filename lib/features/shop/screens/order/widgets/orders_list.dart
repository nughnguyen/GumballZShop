import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

class GOrderListItems extends StatelessWidget {
  const GOrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return ListView.separated(
      shrinkWrap: true,
      itemCount: 5, // Số lượng đơn hàng hiển thị trong danh sách
      separatorBuilder: (_, __) => const SizedBox(height: GSizes.spaceBtwItems),
      itemBuilder: (_, index) => GRoundedContainer(
        showBorder: true,
        padding: const EdgeInsets.all(GSizes.md),
        backgroundColor: dark ? GColors.dark : GColors.light,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// --- HÀNG NGANG 1 (Row 1): Biểu tượng trạng thái, Ngày tháng & Nút Chi tiết
            Row(
              children: [
                /// 1 - Icon trạng thái giao hàng
                const Icon(Iconsax.ship),
                const SizedBox(width: GSizes.spaceBtwItems / 2),

                /// 2 - Khối văn bản hiển thị Trạng thái & Ngày đặt hàng
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Processing',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: GColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '05 Jun 2026',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),

                /// 3 - Nút bấm xem chi tiết đơn hàng
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Iconsax.arrow_right_3, size: GSizes.iconSm),
                ),
              ],
            ), // Row 1
            const SizedBox(height: GSizes.spaceBtwItems),

            /// --- HÀNG NGANG 2 (Row 2): CHIA ĐÔI để chứa cả Mã đơn hàng và Ngày giao dự kiến
            Row(
              children: [
                /// CỘT TRÁI: Hiển thị Mã đơn hàng (Order ID)
                Expanded(
                  child: Row(
                    children: [
                      const Icon(Iconsax.tag),
                      const SizedBox(width: GSizes.spaceBtwItems / 2),

                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Order', style: Theme.of(context).textTheme.labelMedium),
                            Text('#25565', style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                /// CỘT PHẢI: Hiển thị Ngày giao hàng dự kiến (Shipping Date)
                Expanded(
                  child: Row(
                    children: [
                      const Icon(Iconsax.calendar),
                      const SizedBox(width: GSizes.spaceBtwItems / 2),

                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Shipping Date', style: Theme.of(context).textTheme.labelMedium),
                            Text('10 Jun 2026', style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ), // Row 2
          ],
        ),
      ),
    );
  }
}