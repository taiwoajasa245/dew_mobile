import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';
import 'package:dew_mobile/src/screens/onboarding/onboarding_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        AppNavigator.pushReplacementToNextScreen(
          child: OnboardingScreen(),
          name: OnboardingScreen.routeName,
        );
      }
    });

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage(ImagePath.splashScreenBg),
            fit: .cover,
            alignment: .center,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Hero(tag: 'logo', child: AppAssets.load(SvgPath.splashLogo)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
