import 'package:bounce/bounce.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    this.leading,
    this.trialing,
    required this.text,
    this.onTap,
    this.enable = true,
    this.isLoading = false,
    super.key,
    this.backgroundColor,
    this.textColor,
  });

  final Widget? leading;
  final Widget? trialing;
  final String text;
  final VoidCallback? onTap;
  final bool enable;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final bool canTap = enable && !isLoading;

    return Bounce(
      duration: const Duration(milliseconds: 500),
      onTap: canTap
          ? () {
              FocusScope.of(context).unfocus();
              onTap?.call();
            }
          : () => FocusScope.of(context).unfocus(),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: canTap
              ? backgroundColor ?? context.color.surfaceBrand
              : (backgroundColor ?? context.color.surfaceBrand).withValues(
                  alpha: 0.5,
                ),
          borderRadius: BorderRadius.circular(38.r),
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  height: 20.r,
                  width: 20.r,
                  child: CircularProgressIndicator.adaptive(strokeWidth: 2.5),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (leading != null) ...[leading!, SizedBox(width: 10.w)],
                    Text(
                      text,
                      style: context.textTheme.body3.copyWith(
                        color: textColor ?? context.color.surfacePrimary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (trialing != null) ...[SizedBox(width: 10.w), trialing!],
                  ],
                ),
        ),
      ),
    );
  }
}
