import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';
import 'package:dew_mobile/src/screens/onboarding/onboarding_screen3.dart';
import 'package:dew_mobile/src/shared/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreenTwo extends StatelessWidget {
  const OnboardingScreenTwo({super.key});

  static const routeName = '/onboarding2';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surfaceBrand,
      body: Stack(
        children: [
          SafeArea(
            left: false,
            right: false,
            child: Column(
              children: [
                SizedBox(height: 20.h),

                AppAssets.load(SvgPath.logo, height: 50.h, width: 50.w),

                SizedBox(height: 20.h),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 28.w),
                  child: Column(
                    children: [
                      Center(
                        child:
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Hey John, ',
                                    style: context.textTheme.heading1.copyWith(
                                      fontSize: 30.sp,
                                      color: Color(0xffFFECCC),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'Welcome to Dew',
                                    style: context.textTheme.heading1.copyWith(
                                      fontSize: 30.sp,
                                      color: Color(0xffFFECCC),
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ).animate().slide()
                            // .fade(duration: 500.ms)
                            // .scale(delay: 500.ms)
                            .move(delay: 300.ms, duration: 600.ms),
                      ),

                      SizedBox(height: 16.h),

                      Text(
                            'Explore the app, Find some peace of mind to prepare for meditation.',
                            textAlign: TextAlign.center,
                            style: context.textTheme.body3.copyWith(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal,
                              color: Color(0xffEBEAEC),
                            ),
                          )
                          .animate()
                          .slide(delay: 300.ms, duration: 600.ms)
                          .move(delay: 600.ms, duration: 900.ms),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                Expanded(
                  child: Stack(
                    children: [
                      AppAssets.load(SvgPath.cloud01),

                      Center(child: AppAssets.load(SvgPath.ellipse04))
                          .animate()
                          .scale(delay: 1000.ms, duration: 400.ms)
                          .move(delay: 1000.ms, duration: 400.ms),

                      Center(
                        child: AppAssets.load(SvgPath.ellipse03)
                            .animate()
                            .scale(delay: 800.ms, duration: 400.ms)
                            .move(delay: 800.ms, duration: 400.ms),
                      ),

                      Positioned(
                        right: 0,
                        top: 100,
                        child: AppAssets.load(SvgPath.cloud02),
                      ),

                      Center(child: AppAssets.load(SvgPath.ellipse02))
                          .animate()
                          .scale(delay: 600.ms, duration: 400.ms)
                          .move(delay: 600.ms, duration: 400.ms),

                      Center(child: AppAssets.load(SvgPath.ellipse01))
                          .animate()
                          .scale(delay: 400.ms, duration: 400.ms)
                          .move(delay: 400.ms, duration: 400.ms),

                      Expanded(
                        flex: 4,
                        child: Center(
                          child: AppAssets.load(SvgPath.meditatingIllustrate)
                              .animate()
                              .scale(delay: 200.ms, duration: 400.ms)
                              .move(delay: 200.ms, duration: 400.ms),
                        ),
                      ),

                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: context.color.surfaceBrand,
                          ),
                          padding: EdgeInsets.symmetric(vertical: 45.h),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: AppPrimaryButton(
                              text: 'GET STARTED',
                              backgroundColor: Color(0xffEBEAEC),
                              textColor: context.color.textIconHigh,
                              onTap: () {
                                AppNavigator.pushToNextScreen(
                                  child: const OnboardingScreenThree(),
                                  name: OnboardingScreenThree.routeName,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
