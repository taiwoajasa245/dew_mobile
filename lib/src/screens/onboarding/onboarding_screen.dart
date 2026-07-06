import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';
import 'package:dew_mobile/src/screens/auth/login_screen.dart';
import 'package:dew_mobile/src/screens/auth/signup_screen.dart';
import 'package:dew_mobile/src/shared/widget/app_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const routeName = '/onboarding';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            child: AppAssets.load(ImagePath.bgPlaceholder, fit: BoxFit.cover),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 20.h),

                  Hero(
                    tag: 'logo',
                    child: AppAssets.load(
                      SvgPath.logo,
                      height: 50.h,
                      width: 50.w,
                    ),
                  ),

                  SizedBox(height: 5.h),
                  Expanded(
                    flex: 4,
                    child: Center(
                      child: AppAssets.load(ImagePath.illustrationImg),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  Text(
                    'We are what we do',
                    textAlign: TextAlign.center,
                    style: context.textTheme.heading1.copyWith(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 16.h),

                  Text(
                    'Thousand of people are using Dew for smalls meditation',
                    textAlign: TextAlign.center,
                    style: context.textTheme.body3.copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.normal,
                      color: context.color.textIconMid,
                    ),
                  ),

                  const Spacer(),

                  AppPrimaryButton(
                    text: 'Sign Up',
                    onTap: () {
                      AppNavigator.pushToNextScreen(
                        child: const SignUpScreen(),
                        name: SignUpScreen.routeName,
                      );
                    },
                  ),

                  SizedBox(height: 20.h),

                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Already have an account? ',
                          style: context.textTheme.body3.copyWith(
                            fontSize: 16.sp,
                            color: context.color.textIconMid,
                          ),
                        ),
                        TextSpan(
                          text: 'LOG IN',
                          style: context.textTheme.body3.copyWith(
                            fontSize: 16.sp,
                            color: context.color.surfaceBrand,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              AppNavigator.pushToNextScreen(
                                child: const LoginScreen(),
                                name: LoginScreen.routeName,
                              );
                            },
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 5.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
