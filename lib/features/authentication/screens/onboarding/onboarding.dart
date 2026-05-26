import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gumballzshop/features/authentication/screens/onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:gumballzshop/features/authentication/screens/onboarding/widgets/onboarding_next_button.dart';
import 'package:gumballzshop/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:gumballzshop/features/authentication/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/text_strings.dart';
import 'package:gumballzshop/features/authentication/controllers/onboarding/onboarding_controller.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(OnBoardingController());

    return Scaffold(
      body: Stack(
        children: [
          /// --- Màn hình cuộn ngang (Horizontal Scrollable Pages)
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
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

          const OnBoardingDotNavigation(),
          
          const OnBoardingNextButton(),

        ],
      ),
    ); // SỬA LỖI: Đã xóa bỏ hoàn toàn dòng throw UnimplementedError thừa thãi ở đây
  }
}
