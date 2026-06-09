import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/features/shop/screens/product_reviews/widgets/rating_progress_indicaor.dart';
import 'package:gumballzshop/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';

import '../../../../common/widgets/products/rating/rating_indicator.dart';


class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lưu ý: Đã loại bỏ từ khóa 'const' trước Scaffold để cho phép các widget con bên trong nhận dữ liệu động sau này
    return Scaffold(
      /// --- Thanh AppBar tùy chỉnh có nút quay lại (AppBar)
      appBar: GAppBar(
        title: const Text('Reviews & Ratings'),
        showBackArrow: true,
      ), // GAppBar

      /// --- Thân trang cho phép cuộn nội dung danh sách đánh giá (Body)
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(GSizes.defaultSpace), // Tạo khoảng cách đệm chuẩn so với mép viền màn hình
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Ratings and reviews are verified and are from people who use the same type of device that you use.',
              ),
              const SizedBox(height: GSizes.spaceBtwItems),

              /// Ở các bước sau, bạn sẽ thêm Tổng quan điểm số (GOverallProductRating)
              /// và Danh sách bình luận khách hàng (UserReviewCard) tại đây...
              GOverallProductRating(),
              GRatingBarIndicator(rating: 2.9),
              Text('99,222', style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: GSizes.spaceBtwSections),

              ///User review list
              UserReviewCard(),
              UserReviewCard(),
              UserReviewCard(),

            ],
          ), // Column
        ), // Padding
      ), // SingleChildScrollView
    ); // Scaffold
  }
}

