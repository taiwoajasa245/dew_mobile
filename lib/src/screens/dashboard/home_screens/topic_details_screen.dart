import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:dew_mobile/src/core/extension/num_extension.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';
import 'package:dew_mobile/src/models/wellness_model.dart';
import 'package:dew_mobile/src/screens/dashboard/home_screens/music_screen.dart';
import 'package:dew_mobile/src/shared/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopicDetailsScreen extends StatelessWidget {
  const TopicDetailsScreen({super.key, required this.topic});

  final TopicModel topic;
  static const String routeName = "/topic-details-screen";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surfacePrimary,
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Center(
                            child: Hero(
                              tag: topic.title,
                              child: ClipRRect(
                                borderRadius: .only(
                                  bottomLeft: .circular(20),
                                  bottomRight: .circular(20),
                                ),
                                child: AppAssets.load(
                                  // topic.imagePath,
                                  ImagePath.topicDemoImage,
                                  height: 300.h,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),

                          SafeArea(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20.0,
                                vertical: 16,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () => AppNavigator.pop(),
                                    child: AppAssets.load(
                                      SvgPath.arrowCircleBack,
                                    ),
                                  ),
                                  AppAssets.load(SvgPath.heartCircleSvg),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      Padding(
                        padding: .symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              topic.title,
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
                            SizedBox(height: 16),

                            Text(
                              "Ease the mind into a restful night’s sleep with these deep, amblent tones.",
                              style: context.textTheme.body1.copyWith(
                                fontSize: 14,
                                color: context.color.textIconMid,
                              ),
                            ),

                            SizedBox(height: 24),

                            Row(
                              spacing: 50,
                              children: [
                                Row(
                                  spacing: 4,
                                  children: [
                                    AppAssets.load(SvgPath.heartSvg),

                                    Text(
                                      "24.234 Favorits",
                                      style: context.textTheme.body1.copyWith(
                                        fontSize: 14,
                                        color: context.color.textIconMid,
                                      ),
                                    ),
                                  ],
                                ),

                                Row(
                                  spacing: 4,
                                  children: [
                                    AppAssets.load(SvgPath.headphoneSvg),

                                    Text(
                                      "24.234 Favorits",
                                      style: context.textTheme.body1.copyWith(
                                        fontSize: 14,
                                        color: context.color.textIconMid,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 26),

                      Padding(
                        padding: .symmetric(horizontal: 16),
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              "Pick a Narrator",
                              style: context.textTheme.heading3.copyWith(
                                fontSize: 20,
                              ),
                            ),

                            NarratorCard(),
                            NarratorCard(),
                            NarratorCard(),
                            NarratorCard(),
                            NarratorCard(),

                            // ListView.separated(
                            //   itemBuilder: (index, _) {
                            //     return SizedBox(
                            //       height: 200,
                            //       width: do,
                            //       child:
                            //     );
                            //   },
                            //   separatorBuilder: (_, _) => Divider(),
                            //   itemCount: 4,
                            // ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).padding.bottom == 0
                    ? 32
                    : MediaQuery.of(context).padding.bottom + 12,
              ),
              decoration: BoxDecoration(
                color: context.color.surfacePrimary,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Expanded(
                child: AppPrimaryButton(
                  text: "Start",
                  onTap: () => AppNavigator.pushToNextScreen(
                    child: MusciScreen(),
                    name: MusciScreen.routeName,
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

class NarratorCard extends StatelessWidget {
  const NarratorCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: context.color.surfaceBrandSecondary.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.color.border.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Image.asset(
              ImagePath.bgWave,
              width: 60.w,
              height: 60.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Africa American",
                  style: context.textTheme.heading4.copyWith(
                    fontSize: 16.fontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "10 MIN",
                  style: context.textTheme.body4.copyWith(
                    fontSize: 12.fontSize,
                    color: context.color.textIconMid,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.play_circle_fill_rounded,
              color: context.color.surfaceBrand,
              size: 36.r,
            ),
            onPressed: () {
              AppNavigator.pushToNextScreen(
                child: MusciScreen(),
                name: MusciScreen.routeName,
              );
            },
          ),
        ],
      ),
    );
  }
}
