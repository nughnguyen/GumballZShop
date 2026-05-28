import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gumballzshop/common/widgets/login_signup/form_divider.dart';
import 'package:gumballzshop/common/widgets/login_signup/social_buttons.dart';
import 'package:gumballzshop/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/constants/text_strings.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(GSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ///Title
              Text(
                GTexts.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: GSizes.spaceBtwSections),

              ///Form
              GSignupForm(),
              const SizedBox(height: GSizes.spaceBtwSections),

              ///Divider
              GFormDivider(dividerText: GTexts.orSignInWith.capitalize!),
              const SizedBox(height: GSizes.spaceBtwSections),


              ///Social buttons
              const GSocialButtons(),
              const SizedBox(height: GSizes.spaceBtwSections),
            ],
          ),
        ),
      ),
    );
  }
}


