import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:gumballzshop/common/widgets/products/rating/rating_indicator.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';
import 'package:readmore/readmore.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({
    super.key,
  }); // Đã rút gọn constructor chuẩn theo cú pháp Flutter hiện đại

  @override
  Widget build(BuildContext context) {
    // Biến dark dùng để kiểm tra chế độ nền tối/sáng nếu cần tinh chỉnh màu sắc sau này
    final dark = GHelperFunctions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// --- 1. Tiêu đề phản hồi: Ảnh đại diện, Tên khách hàng và nút Thêm tùy chọn
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const CircleAvatar(backgroundImage: AssetImage(GImages.user)),
                const SizedBox(width: GSizes.spaceBtwItems),

                Text('John Doe', style: Theme.of(context).textTheme.titleLarge),
              ],
            ), // Row nội bộ chứa Avatar + Name

            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
          ],
        ),
        // Row tổng phía trên

        /// ĐÃ SỬA: Đổi từ 'width' sang 'height' vì widget nằm trong trục dọc của Column
        const SizedBox(height: GSizes.spaceBtwItems),

        /// Review
        Row(
          children: [
            GRatingBarIndicator(rating: 3),
            const SizedBox(width: GSizes.spaceBtwItems),
            Text('01 Nov, 2026', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        const SizedBox(width: GSizes.spaceBtwItems),
        ReadMoreText(
          'hhhh h hhhh hh hh h h hh hh hhh hh hh h hh hh hhh hhh h hhh hh hhh hh hhh hh hh iiii ii iiii iiiii iiii     nnn  nnf n fff fff ff ff ff fff ffff ffjjj jjjj j  !!! !!',
          trimLines: 2,
          trimMode: TrimMode.Line,
          trimExpandedText: 'show less',
          trimCollapsedText: 'show more',
          moreStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: GColors.primaryColor,
          ),
          lessStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: GColors.primaryColor,
          ),
        ),
        const SizedBox(width: GSizes.spaceBtwItems),

        ///Company review
        GRoundedContainer(
          backgroundColor: dark ? GColors.darkerGrey : GColors.grey,
          child: Padding(padding: EdgeInsets.all(GSizes.md),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("G's Store", style: Theme.of(context).textTheme.titleMedium),
                  Text("2 Nov, 2026", style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
              const SizedBox(width: GSizes.spaceBtwItems),
              ReadMoreText(
                'hhhh h hhhh hh hh h h hh hh hhh hh hh h hh hh hhh hhh h hhh hh hhh hh hhh hh hh iiii ii iiii iiiii iiii     nnn  nnf n fff fff ff ff ff fff ffff ffjjj jjjj j  !!! !!',
                trimLines: 2,
                trimMode: TrimMode.Line,
                trimExpandedText: 'show less',
                trimCollapsedText: 'show more',
                moreStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: GColors.primaryColor,
                ),
                lessStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: GColors.primaryColor,
                ),
              ),
              const SizedBox(width: GSizes.spaceBtwItems),
            ],
          ),
          ),
        ),
        const SizedBox(height: GSizes.spaceBtwSections),
      ],
    ); // Column
  }
}
