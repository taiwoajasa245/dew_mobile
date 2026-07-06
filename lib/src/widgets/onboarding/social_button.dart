import 'package:bounce/bounce.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.borderColor,
    this.showBorder = true,
    this.textColor,
    this.height,
    this.borderRadius,
  });

  final Widget icon;
  final String label;
  final VoidCallback onPressed;

  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;
  final bool showBorder;
  final double? height;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Bounce(
      duration: const Duration(milliseconds: 120),
      onTap: onPressed,
      child: Container(
        height: height ?? 56.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          borderRadius: BorderRadius.circular(borderRadius ?? 30.r),
          border: showBorder
              ? Border.all(color: borderColor ?? context.color.textIconMid)
              : null,
        ),
        child: Row(
          children: [
            icon,

            Expanded(
              child: Center(
                child: Text(
                  label,
                  style: context.textTheme.body1.copyWith(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: textColor ?? context.color.textIconMid,
                  ),
                ),
              ),
            ),

            // Keeps the text centered
            SizedBox(width: 24.w, child: const SizedBox()),
          ],
        ),
      ),
    );
  }
}
