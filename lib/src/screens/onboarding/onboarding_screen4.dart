import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';
import 'package:dew_mobile/src/screens/dashboard/base_view_screen.dart';
import 'package:dew_mobile/src/shared/widget/app_button.dart';
import 'package:dew_mobile/src/widgets/onboarding/day_selector.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreenFour extends StatefulWidget {
  const OnboardingScreenFour({super.key});

  static const routeName = '/onboarding4';

  @override
  State<OnboardingScreenFour> createState() => _OnboardingScreenFourState();
}

class _OnboardingScreenFourState extends State<OnboardingScreenFour> {
  bool _isLoading = false;

  Future<void> _handleRegister() async {
    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isLoading = false);

    AppNavigator.popUntil(name: BaseViewScreen.routeName);
    AppNavigator.pushToNextScreen(
      name: BaseViewScreen.routeName,
      child: BaseViewScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                SizedBox(height: 40.h),
                Text(
                  'What time would you like to meditate?',
                  style: context.textTheme.heading1.copyWith(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Any time you can choose but We recommend first thing in th morning.',
                  style: context.textTheme.body3.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.normal,
                    color: context.color.textIconMid,
                  ),
                  textAlign: TextAlign.start,
                ),

                SizedBox(height: 24.h),

                SizedBox(
                  height: 250,
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.time,
                    use24hFormat: false,
                    initialDateTime: DateTime.now(),
                    onDateTimeChanged: (DateTime newTime) {
                      print(newTime);
                    },
                  ),
                ),

                SizedBox(height: 24.h),
                Text(
                  'Which day would you like to meditate?',
                  style: context.textTheme.heading1.copyWith(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Any time you can choose but We recommend first thing in th morning.',
                  style: context.textTheme.body3.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.normal,
                    color: context.color.textIconMid,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: 40.h),

                const DaySelector(),

                SizedBox(height: 40.h),

                AppPrimaryButton(
                  text: "GET STARTED",
                  isLoading: _isLoading,
                  onTap: _handleRegister,
                ),

                SizedBox(height: 6.h),

                AppPrimaryButton(
                  text: "NO THANKS",
                  backgroundColor: Colors.transparent,
                  textColor: context.color.textIconHigh,

                  onTap: _handleRegister,
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
