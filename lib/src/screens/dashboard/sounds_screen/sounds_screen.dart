import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:dew_mobile/src/core/extension/num_extension.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';
import 'package:dew_mobile/src/models/wellness_model.dart';
import 'package:dew_mobile/src/screens/dashboard/home_screens/music_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SoundsScreen extends StatefulWidget {
  const SoundsScreen({super.key});

  @override
  State<SoundsScreen> createState() => _SoundsScreenState();
}

class _SoundsScreenState extends State<SoundsScreen> {
  final List<SoundModel> soundsList = [
    const SoundModel(
      id: "1",
      title: "Rainfall Relaxation",
      duration: "45 Min",
      category: "Nature",
      imagePath: ImagePath.musicBg,
    ),
    const SoundModel(
      id: "2",
      title: "Deep Sleep Ocean",
      duration: "1 Hour",
      category: "Sleep",
      imagePath: ImagePath.topic2,
    ),
    const SoundModel(
      id: "3",
      title: "Zen Garden Flute",
      duration: "30 Min",
      category: "Focus",
      imagePath: ImagePath.topic3,
    ),
    const SoundModel(
      id: "4",
      title: "Ambient Forest Walks",
      duration: "25 Min",
      category: "Nature",
      imagePath: ImagePath.topic4,
    ),
    const SoundModel(
      id: "5",
      title: "White Noise Machine",
      duration: "2 Hours",
      category: "Sleep",
      imagePath: ImagePath.musicBg,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    return Scaffold(
      backgroundColor: colors.surfacePrimary,
      body: Stack(
        children: [
          // Background ambient circles
          Positioned(
            top: -50.h,
            left: -50.w,
            child: Container(
              width: 250.w,
              height: 250.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    colors.surfaceBrand.withValues(alpha: 0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Sounds',
                        style: context.textTheme.heading1.copyWith(
                          fontSize: 28.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      CircleAvatar(
                        backgroundColor: colors.surfaceBrandSecondary,
                        child: Icon(
                          Icons.audiotrack_rounded,
                          color: colors.surfaceBrand,
                          size: 20.r,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Explore calm and relaxing auditory escapes',
                    style: context.textTheme.body4.copyWith(
                      color: colors.textIconMid,
                      fontSize: 14.fontSize,
                    ),
                  ),
                  SizedBox(height: 24.h),

                  Expanded(
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: soundsList.length,
                      itemBuilder: (context, index) {
                        final sound = soundsList[index];
                        return Container(
                          margin: EdgeInsets.only(bottom: 16.h),
                          padding: EdgeInsets.all(12.r),
                          decoration: BoxDecoration(
                            color: colors.surfaceBrandSecondary.withValues(
                              alpha: 0.15,
                            ),
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: colors.border.withValues(alpha: 0.5),
                            ),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.asset(
                                  sound.imagePath,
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
                                      sound.title,
                                      style: context.textTheme.heading4
                                          .copyWith(
                                            fontSize: 16.fontSize,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Row(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8.w,
                                            vertical: 2.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: colors.surfaceBrand
                                                .withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(
                                              6.r,
                                            ),
                                          ),
                                          child: Text(
                                            sound.category,
                                            style: context.textTheme.body4
                                                .copyWith(
                                                  fontSize: 10.fontSize,
                                                  color: colors.surfaceBrand,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                        ),
                                        SizedBox(width: 8.w),
                                        Text(
                                          sound.duration,
                                          style: context.textTheme.body4
                                              .copyWith(
                                                fontSize: 12.fontSize,
                                                color: colors.textIconMid,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.play_circle_fill_rounded,
                                  color: colors.surfaceBrand,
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
                      },
                    ),
                  ),
                  SizedBox(height: 80.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
