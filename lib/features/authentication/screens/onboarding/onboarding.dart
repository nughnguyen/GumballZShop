import 'package:flutter/material.dart';
import 'package:gumballzshop/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:gumballzshop/features/authentication/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/constants/text_strings.dart';
import 'package:gumballzshop/utils/device/device_ultility.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// --- Màn hình cuộn ngang (Horizontal Scrollable Pages)
          PageView(
            children: const [
              OnBoardingPage(
                image: GImages.onBoardingImage1,
                title: GTexts.onBoardingTitle1,
                subTitle: GTexts.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: GImages.onBoardingImage2,
                title: GTexts.onBoardingTitle2,
                subTitle: GTexts.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: GImages.onBoardingImage3,
                title: GTexts.onBoardingTitle3,
                subTitle: GTexts.onBoardingSubTitle3,
              ),
            ],
          ),

          // Bạn có thể tiếp tục thêm Nút Skip, Chấm tròn chọn trang ở dưới này bên trong Stack...
          const OnBoardingSkip(),

          Positioned(
            bottom: GDeviceUtils.getBottomNavigationBarHeight() + 25,
            left: GSizes.defaultSpace,
            child: SmoothPageIndicator(
              controller: PageController(),
              count: 3,
              effect: const ExpandingDotsEffect(activeDotColor: GColors.dark, dotHeight: 6),
            ),
          ),

        ],
      ),
    ); // SỬA LỖI: Đã xóa bỏ hoàn toàn dòng throw UnimplementedError thừa thãi ở đây
  }
}
