import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gumballzshop/features/authentication/screens/login/login.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/text_strings.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';
import '../../../../common/widgets/success_screen/success_screen.dart';
import '../../../../utils/constants/sizes.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Ẩn nút back mặc định
        actions: [
          IconButton(
            // Dùng offAll để xóa sạch các luồng đăng ký khi người dùng muốn hủy bỏ và quay lại Login
            onPressed: () => Get.offAll(() => const LoginScreen()),
            icon: const Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(GSizes.defaultSpace),
          child: Column(
            children: [
              /// Image Minh họa gửi Email thành công
              Image(
                image: AssetImage(GImages.deliveredEmailIllustration),
                width: GHelperFunctions.screenWidth(context) * 0.6,
              ),
              const SizedBox(height: GSizes.spaceBtwSections),

              /// Title & SubTitle
              Text(
                GTexts.confirmEmail,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: GSizes.spaceBtwItems),

              // Email người nhận thực tế (sau này có thể truyền động qua Constructor)
              Text(
                'support@gmail.com',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: GSizes.spaceBtwItems),
              Text(
                GTexts.confirmEmailSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: GSizes.spaceBtwSections),

              /// Buttons Hành Động
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  // ĐÃ TỐI ƯU: Sử dụng Get.off thay cho Get.to để hủy màn hình xác thực này đi khi qua màn hình Success
                  onPressed: () => Get.off(
                        () => SuccessScreen(
                      image: GImages.staticSuccessIllustration,
                      title: GTexts.yourAccountCreatedTitle,
                      subTitle: GTexts.yourAccountCreatedSubTitle,
                      // ĐÃ TỐI ƯU: Tại đích đến cuối cùng của thành công, dùng offAll để dọn sạch Stack cũ đưa về Login làm gốc
                      onPressed: () => Get.offAll(() => const LoginScreen()),
                    ),
                  ),
                  child: const Text(GTexts.signIn), // Hoặc GTexts.gContinue tùy hằng số của bạn
                ),
              ),
              const SizedBox(height: GSizes.spaceBtwItems),

              /// Nút gửi lại Email kích hoạt
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {}, // Xử lý logic trigger gửi lại email ở đây
                  child: const Text(GTexts.resendEmail),
                ),
              ),
            ],
          ), // Column
        ), // Padding
      ), // SingleChildScrollView
    ); // Scaffold
  }
}