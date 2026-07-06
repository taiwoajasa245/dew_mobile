import 'package:bounce/bounce.dart';
import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MusciScreen extends StatefulWidget {
  const MusciScreen({super.key});

  static const String routeName = "/topic-details-screen";

  @override
  State<MusciScreen> createState() => _MusciScreenState();
}

class _MusciScreenState extends State<MusciScreen> {
  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage(ImagePath.musicBg),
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
                  Padding(
                    padding: .symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Focus Attention",
                          style: context.textTheme.heading1.copyWith(
                            fontSize: 32,
                          ),
                        ),
                        SizedBox(height: 8),

                        Text(
                          "COURSE",
                          style: context.textTheme.body1.copyWith(
                            fontSize: 14,
                            color: context.color.textIconMid,
                          ),
                        ),
                        SizedBox(height: 24),

                        Padding(
                          padding: .symmetric(horizontal: 60.w),
                          child: Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Icon(
                                Icons.forward_10_rounded,
                                size: 36,
                                color: context.color.textIconMid,
                              ),

                              Container(
                                padding: .all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Color(0xffBABCC6),
                                ),
                                child: Bounce(
                                  onTap: () => setState(() {
                                    isPlaying = !isPlaying;
                                  }),
                                  child: Container(
                                    padding: .all(24),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      color: context.color.textIconHigh,
                                    ),
                                    child: Icon(
                                      isPlaying
                                          ? Icons.pause_rounded
                                          : Icons.play_arrow_rounded,
                                      color: Color(0xffFBFBFB),
                                      size: 36,
                                    ),
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.forward_10_rounded,
                                size: 36,
                                color: context.color.textIconMid,
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 48),

                        Padding(
                          padding: .symmetric(horizontal: 30.w),
                          child: LinearProgressIndicator(
                            value: 0.2,
                            backgroundColor: Color(0xffA0A3B1),
                            color: context.color.textIconHigh,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => AppNavigator.pop(),
                      child: AppAssets.load(SvgPath.closeCircleSvg),
                    ),
                    AppAssets.load(SvgPath.heartCircleSvg),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
