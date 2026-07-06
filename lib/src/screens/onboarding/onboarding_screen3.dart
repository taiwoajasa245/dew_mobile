import 'package:bounce/bounce.dart';
import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';
import 'package:dew_mobile/src/screens/onboarding/onboarding_screen4.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreenThree extends StatelessWidget {
  const OnboardingScreenThree({super.key});

  static const routeName = '/onboarding3';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: AppAssets.load(
              ImagePath.bgPlaceholder02,
              width: 1.sw,
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  SizedBox(height: 40.h),
                  RichText(
                    text: TextSpan(
                      text: 'What Brings you ',
                      style: context.textTheme.heading1.copyWith(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text: 'to Dew?',
                          style: context.textTheme.heading1.copyWith(
                            fontSize: 28.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'choose a topic to focuse on',
                    style: context.textTheme.body3.copyWith(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.normal,
                      color: context.color.textIconMid,
                    ),
                    textAlign: TextAlign.start,
                  ),

                  SizedBox(height: 24.h),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: .start,
                            spacing: 8.w,
                            children: [
                              CardTopic(
                                icon: ImagePath.topic1,
                                onTap: () {
                                  AppNavigator.pushToNextScreen(
                                    child: const OnboardingScreenFour(),
                                    name: OnboardingScreenFour.routeName,
                                  );
                                },
                              ),
                              CardTopic(
                                icon: ImagePath.topic2,
                                onTap: () {
                                  AppNavigator.pushToNextScreen(
                                    child: const OnboardingScreenFour(),
                                    name: OnboardingScreenFour.routeName,
                                  );
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 24.h),

                          Row(
                            crossAxisAlignment: .start,
                            spacing: 24.w,
                            children: [
                              CardTopic(
                                icon: ImagePath.topic3,
                                onTap: () {
                                  AppNavigator.pushToNextScreen(
                                    child: const OnboardingScreenFour(),
                                    name: OnboardingScreenFour.routeName,
                                  );
                                },
                              ),
                              CardTopic(
                                icon: ImagePath.topic4,
                                onTap: () {
                                  AppNavigator.pushToNextScreen(
                                    child: const OnboardingScreenFour(),
                                    name: OnboardingScreenFour.routeName,
                                  );
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 24.h),

                          Row(
                            crossAxisAlignment: .start,
                            spacing: 24.w,
                            children: [
                              CardTopic(
                                icon: ImagePath.topic5,
                                onTap: () {
                                  AppNavigator.pushToNextScreen(
                                    child: const OnboardingScreenFour(),
                                    name: OnboardingScreenFour.routeName,
                                  );
                                },
                              ),
                              CardTopic(
                                icon: ImagePath.topic6,
                                onTap: () {
                                  AppNavigator.pushToNextScreen(
                                    child: const OnboardingScreenFour(),
                                    name: OnboardingScreenFour.routeName,
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CardTopic extends StatelessWidget {
  const CardTopic({super.key, required this.onTap, required this.icon});

  final VoidCallback onTap;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Bounce(
        duration: const Duration(milliseconds: 500),
        onTap: onTap,
        child: AppAssets.load(icon, width: 1.sw, fit: BoxFit.cover),
      ),
    );
  }
}
