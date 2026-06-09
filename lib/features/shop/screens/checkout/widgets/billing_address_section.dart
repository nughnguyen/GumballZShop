import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/texts/section_heading.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';

class GBillingAddressSection extends StatelessWidget {
  const GBillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 1. Tiêu đề khối kèm nút thay đổi (Shipping Address Heading)
        GSectionHeading(
          title: 'Shipping Address',
          buttonTitle: 'Change',
          onPressed: () {},
        ),

        /// 2. Họ và tên người nhận hàng
        Text('Nguyễn Quốc Hưng', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: GSizes.spaceBtwItems / 2),

        /// 3. Số điện thoại liên hệ
        Row(
          children: [
            const Icon(Icons.phone, color: GColors.grey, size: 16),
            const SizedBox(width: GSizes.spaceBtwItems),
            Text('(+84) 317 8059528', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        const SizedBox(height: GSizes.spaceBtwItems / 2),

        /// 4. Địa chỉ giao hàng chi tiết
        Row(
          children: [
            const Icon(Icons.location_history, color: GColors.grey, size: 16),
            const SizedBox(width: GSizes.spaceBtwItems),
            Expanded(
              child: Text(
                'Củ Chi, Hồ Chí Minh, Vietnam',
                style: Theme.of(context).textTheme.bodyMedium,
                softWrap: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}