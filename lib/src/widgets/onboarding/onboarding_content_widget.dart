import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:flutter/material.dart';

class OnboardingContent extends StatefulWidget {
  const OnboardingContent({super.key, this.text, this.image, this.header});
  final String? text, image, header;

  @override
  State<OnboardingContent> createState() => _OnboardingContentState();
}

class _OnboardingContentState extends State<OnboardingContent> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Spacer(),
        AppAssets.load(
          widget.image!,
          fit: BoxFit.contain,
          height: 285,
          width: 245,
        ),

        Spacer(flex: 1),
        Text(
          widget.header ?? "WHEELIO",
          style: context.textTheme.heading1.copyWith(
            fontSize: 24,
            color: context.color.surfaceBrand,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            widget.text!,
            textAlign: TextAlign.center,
            style: context.textTheme.body1.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: context.color.textIconMid,
            ),
          ),
        ),
      ],
    );
  }
}
