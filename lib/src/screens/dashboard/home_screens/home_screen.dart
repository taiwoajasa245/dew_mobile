import 'package:dew_mobile/src/core/constants/app_assets.dart';
import 'package:bounce/bounce.dart';
import 'package:dew_mobile/src/core/extension/context_extension.dart';
import 'package:dew_mobile/src/core/extension/num_extension.dart';
import 'package:dew_mobile/src/core/theme/app_color_extension.dart';
import 'package:dew_mobile/src/models/wellness_model.dart';
import 'package:dew_mobile/src/core/navigation/navigator.dart';
import 'package:dew_mobile/src/screens/dashboard/home_screens/topic_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeDemoPage extends StatefulWidget {
  const HomeDemoPage({super.key});

  @override
  State<HomeDemoPage> createState() => _HomeDemoPageState();
}

class _HomeDemoPageState extends State<HomeDemoPage> {
  String selectedMood = "Calm";

  final List<String> moods = ["Calm", "Relaxed", "Focus", "Sleepy", "Anxious"];

  final List<TopicModel> topics = [
    const TopicModel(
      title: "Reduce Anxiety",
      duration: "10-15 Min",
      imagePath: ImagePath.topic1,
    ),
    const TopicModel(
      title: "Deep Sleep",
      duration: "20-30 Min",
      imagePath: ImagePath.topic2,
    ),
    const TopicModel(
      title: "Daily Focus",
      duration: "5-10 Min",
      imagePath: ImagePath.topic3,
    ),
    const TopicModel(
      title: "Morning Chill",
      duration: "8-12 Min",
      imagePath: ImagePath.topic4,
    ),
    const TopicModel(
      title: "Stress Relief",
      duration: "15-20 Min",
      imagePath: ImagePath.topic5,
    ),
    const TopicModel(
      title: "Self-Love",
      duration: "10 Min",
      imagePath: ImagePath.topic6,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    return Scaffold(
      backgroundColor: colors.surfacePrimary,
      body: Stack(
        children: [
          Positioned(
            top: -100.h,
            right: -100.w,
            child: Container(
              width: 300.w,
              height: 300.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    colors.surfaceBrand.withValues(alpha: 0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),

                  Padding(
                    padding: .symmetric(horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Good Morning, Taiwo',
                              style: context.textTheme.body4.copyWith(
                                fontSize: 24.fontSize,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'We Wish you have a good day',
                              style: context.textTheme.heading1.copyWith(
                                color: colors.textIconMid,
                                fontSize: 14.fontSize,
                                fontWeight: .normal,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: CircleAvatar(
                            radius: 22.r,
                            // backgroundColor: colors.surfaceBrandSecondary,
                            child: Icon(
                              Icons.person_outline_rounded,
                              // color: colors.surfaceBrand,
                              size: 24.r,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 28.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'How are you feeling today?',
                      style: context.textTheme.heading3.copyWith(
                        fontSize: 18.fontSize,
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: .only(left: 20.w),
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: moods.map((mood) {
                        final isSelected = selectedMood == mood;
                        return Padding(
                          padding: EdgeInsets.only(right: 8.w),
                          child: GestureDetector(
                            onTap: () => setState(() => selectedMood = mood),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 18.w,
                                vertical: 10.h,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? colors.surfaceBrand
                                    : colors.surfaceBrandSecondary.withValues(
                                        alpha: 0.3,
                                      ),
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: Text(
                                mood,
                                style: context.textTheme.body3.copyWith(
                                  fontSize: 14.fontSize,
                                  color: isSelected
                                      ? colors.surfacePrimary
                                      : colors.textIconHigh,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  SizedBox(height: 28.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'Recomended for you',
                      style: context.textTheme.heading3.copyWith(
                        fontSize: 18.fontSize,
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  SingleChildScrollView(
                    scrollDirection: .horizontal,
                    padding: .only(left: 20.w),
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      spacing: 16,
                      children: .generate(topics.length, (index) {
                        final topic = topics[index];
                        return SizedBox(
                          height: 200,
                          width: 180,
                          child: TopicsCard(
                            colors: colors,
                            topic: topic,
                            onTap: () {
                              AppNavigator.pushToNextScreen(
                                child: TopicDetailsScreen(topic: topic),
                                name: TopicDetailsScreen.routeName,
                              );
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  SizedBox(height: 28.h),

                  Container(
                    width: .infinity,
                    margin: .symmetric(horizontal: 16.w),
                    padding: .all(20.r),
                    decoration: BoxDecoration(
                      color: colors.surfaceBrandSecondary,
                      borderRadius: .circular(16.r),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.surfaceBrand,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Text(
                                  'DAILY LIGHT',
                                  style: context.textTheme.body4.copyWith(
                                    fontSize: 10.fontSize,
                                    color: colors.surfacePrimary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 12.h),
                              Text(
                                'Morning Meditation',
                                style: context.textTheme.heading2.copyWith(
                                  fontSize: 18.fontSize,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 6.h),
                              Text(
                                'Start your day with clarity, breathing exercises, and focus.',
                                style: context.textTheme.body4.copyWith(
                                  color: colors.textIconMid,
                                  fontSize: 12.fontSize,
                                  height: 1.4,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.play_arrow_rounded,
                                  color: Colors.white,
                                ),
                                label: const Text('Play'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: colors.surfaceBrand,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12.w),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Image.asset(
                            ImagePath.illustrationImg,
                            width: 100.w,
                            height: 100.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 28.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'Choose a topic to start',
                      style: context.textTheme.heading3.copyWith(
                        fontSize: 18.fontSize,
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  GridView.builder(
                    shrinkWrap: true,
                    padding: .symmetric(horizontal: 16.w),
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16.w,
                      mainAxisSpacing: 16.h,
                      childAspectRatio: 0.82,
                    ),
                    itemCount: topics.length,
                    itemBuilder: (context, index) {
                      final topic = topics[index];
                      return TopicsCard(
                        colors: colors,
                        topic: topic,
                        onTap: () {
                          AppNavigator.pushToNextScreen(
                            child: TopicDetailsScreen(topic: topic),
                            name: TopicDetailsScreen.routeName,
                          );
                        },
                      );
                    },
                  ),

                  SizedBox(height: 50.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TopicsCard extends StatelessWidget {
  const TopicsCard({
    super.key,
    required this.colors,
    required this.topic,
    required this.onTap,
  });

  final AppThemeColorsExtension colors;
  final TopicModel topic;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Bounce(
      duration: const Duration(milliseconds: 500),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surfaceBrandSecondary.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: colors.border.withValues(alpha: 0.6)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
                child: Image.asset(
                  topic.imagePath,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    topic.title,
                    style: context.textTheme.heading4.copyWith(
                      fontSize: 14.fontSize,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    topic.duration,
                    style: context.textTheme.body4.copyWith(
                      color: colors.textIconMid,
                      fontSize: 11.fontSize,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
