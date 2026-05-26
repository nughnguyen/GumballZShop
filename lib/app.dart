import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gumballzshop/utils/theme/theme.dart';
import 'package:gumballzshop/features/authentication/screens/onboarding/onboarding.dart';

class App extends StatelessWidget{
  const App({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      themeMode: ThemeMode.system,
      theme: GAppTheme.lightTheme,
      darkTheme: GAppTheme.darkTheme,
      home: const OnBoardingScreen(),
    );
  }
}
