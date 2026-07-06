import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:dew_mobile/src/core/extension/num_extension.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';
import 'package:dew_mobile/src/screens/auth/signup_screen.dart';
import 'package:dew_mobile/src/screens/onboarding/onboarding_screen2.dart';
import 'package:dew_mobile/src/shared/widget/app_button.dart';
import 'package:dew_mobile/src/shared/widget/app_text_field.dart';
import 'package:dew_mobile/src/widgets/onboarding/social_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String routeName = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _passwordVisible = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_animationController);

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      await Future.delayed(const Duration(seconds: 2));

      setState(() => _isLoading = false);

      AppNavigator.pushReplacementToNextScreen(
        name: OnboardingScreenTwo.routeName,
        child: OnboardingScreenTwo(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    return Scaffold(
      backgroundColor: colors.surfacePrimary,
      body: Stack(
        children: [
          Positioned(
            child: AppAssets.load(ImagePath.patternImg, fit: BoxFit.cover),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.h),

                        GestureDetector(
                          onTap: () => AppNavigator.pop(),
                          child: AppAssets.load(SvgPath.arrowCircleBack),
                        ),
                        SizedBox(height: 24.h),

                        Center(
                          child: Text(
                            'Welcome Back!',
                            style: context.textTheme.heading1.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 28.fontSize,
                            ),
                          ),
                        ),

                        SizedBox(height: 24.h),

                        Row(
                          children: [
                            Expanded(
                              child: SocialButton(
                                backgroundColor: Color(0xff7583CA),
                                icon: AppAssets.load(SvgPath.facebookSvg),
                                label: "CONTINUE WITH FACEBOOK",
                                textColor: Color(0xffffffff),
                                onPressed: () {
                                  AppNavigator.pushReplacementToNextScreen(
                                    name: OnboardingScreenTwo.routeName,
                                    child: OnboardingScreenTwo(),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 24.h),

                        Row(
                          children: [
                            Expanded(
                              child: SocialButton(
                                icon: AppAssets.load(SvgPath.googleSvg),
                                label: "CONTINUE WITH GOOGLE",
                                textColor: Color(0xff3F414E),
                                onPressed: () {},
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 24.h),

                        Center(
                          child: Text(
                            'OR LOG IN WITH EMAIL',
                            style: context.textTheme.body3.copyWith(
                              fontSize: 14.sp,
                              color: context.color.textIconMid,
                            ),
                          ),
                        ),

                        SizedBox(height: 24.h),

                        AppTextField(
                          controller: _emailController,
                          hintText: "Enter your email",
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: colors.textIconMid,
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return "Email required";
                            }
                            if (!v.contains('@')) {
                              return "Enter a valid email";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20.h),

                        AppTextField(
                          controller: _passwordController,
                          hintText: "Password",
                          obscureText: !_passwordVisible,
                          prefixIcon: Icon(
                            Icons.lock_outline_rounded,
                            color: colors.textIconMid,
                          ),
                          suffixIcon: GestureDetector(
                            onTap: () => setState(
                              () => _passwordVisible = !_passwordVisible,
                            ),
                            child: AppAssets.load(
                              _passwordVisible
                                  ? SvgPath.eyeOpen
                                  : SvgPath.eyeClose,
                              height: 14.h,
                              width: 14.w,
                              colorFilter: ColorFilter.mode(
                                colors.textIconMid,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          validator: (v) => (v == null || v.length < 6)
                              ? "Min 6 characters"
                              : null,
                        ),
                        SizedBox(height: 20.h),

                        AppPrimaryButton(
                          text: "LOG IN",
                          isLoading: _isLoading,
                          onTap: _handleSignUp,
                        ),

                        SizedBox(height: 16.h),

                        Center(
                          child: Text(
                            'Forgot Password?',
                            style: context.textTheme.body3.copyWith(
                              fontSize: 14.sp,
                              color: context.color.textIconMid,
                            ),
                          ),
                        ),

                        SizedBox(height: 130.h),

                        Center(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "DON'T HAVE AN ACCOUNT? ",
                                  style: context.textTheme.body3.copyWith(
                                    fontSize: 16.sp,
                                    color: context.color.textIconMid,
                                  ),
                                ),
                                TextSpan(
                                  text: 'SIGN UP',
                                  style: context.textTheme.body3.copyWith(
                                    fontSize: 16.sp,
                                    color: context.color.surfaceBrand,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      AppNavigator.pushToNextScreen(
                                        child: const SignUpScreen(),
                                        name: SignUpScreen.routeName,
                                      );
                                    },
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
