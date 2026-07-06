import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImagePath {
  // Backgrounds
  static const splashScreenBg = 'assets/images/pngs/splash_screen_bg.png';
  static const bgPlaceholder = 'assets/images/pngs/bg_placeholder_img.png';
  static const bgPlaceholder02 = 'assets/images/pngs/bg_placeholder_img_02.png';
  static const bgWave = 'assets/images/pngs/bg_wave.png';
  static const patternImg = 'assets/images/pngs/pattern_img.png';
  static const musicBg = 'assets/images/pngs/music_bg.png';

  // Illustrations
  static const focusImg = 'assets/images/pngs/focus_img.png';
  static const happinessImg = 'assets/images/pngs/happiness_img.png';
  static const illustrationImg = 'assets/images/pngs/illustration_img.png';

  // Topics
  static const topic1 = 'assets/images/pngs/topic_1.png';
  static const topic2 = 'assets/images/pngs/topic_2.png';
  static const topic3 = 'assets/images/pngs/topic_3.png';
  static const topic4 = 'assets/images/pngs/topic_4.png';
  static const topic5 = 'assets/images/pngs/topic_5.png';
  static const topic6 = 'assets/images/pngs/topic_6.png';
  static const topicDemoImage = 'assets/images/pngs/topic_demo_image.png';
}

class SvgPath {
  // Logo
  static const logo = 'assets/images/svgs/logo.svg';
  static const splashLogo = 'assets/images/svgs/splash_logo.svg';

  // Social Icons
  static const appleSvg = 'assets/images/svgs/apple_svg.svg';
  static const googleSvg = 'assets/images/svgs/google_svg.svg';
  static const facebookSvg = 'assets/images/svgs/facebook_svg.svg';

  // Navigation Icons
  static const homeIcon = 'assets/images/svgs/home.svg';
  static const profileIcon = 'assets/images/svgs/profile.svg';

  // Heart Icons
  static const heartSvg = 'assets/images/svgs/heart_svg.svg';
  static const heartOutlined = 'assets/images/svgs/heart_outlined.svg';
  static const heartCircleSvg = 'assets/images/svgs/heart_circle_svg.svg';
  static const heartPurpleSvg = 'assets/images/svgs/heart_purple_svg.svg';

  // Illustrations
  static const headphoneSvg = 'assets/images/svgs/headphone_svg.svg';
  static const meditatingIllustrate =
      'assets/images/svgs/meditating_illustrate_svg.svg';
  static const personListenToMusic =
      'assets/images/svgs/person_listen_to_musci.svg';

  // Decorative Elements
  static const cloud01 = 'assets/images/svgs/cloud_01.svg';
  static const cloud02 = 'assets/images/svgs/cloud_02.svg';
  static const ellipse01 = 'assets/images/svgs/ellipse_01.svg';
  static const ellipse02 = 'assets/images/svgs/ellipse_02.svg';
  static const ellipse03 = 'assets/images/svgs/ellipse_03.svg';
  static const ellipse04 = 'assets/images/svgs/ellipse_04.svg';

  // UI Icons
  static const arrowCircleBack = 'assets/images/svgs/arrow_circle_back.svg';
  static const closeCircleSvg = 'assets/images/svgs/close_circle_svg.svg';
  static const eyeOpen = 'assets/images/svgs/eye_open.svg';
  static const eyeClose = 'assets/images/svgs/eye_close.svg';
}

class AppAssets {
  static Widget load(
    String path, {
    double? width,
    double? height,
    BoxFit? fit,
    Color? color,
    ColorFilter? colorFilter,
    BlendMode? blendMode,
    double? scale,
  }) {
    if (path.endsWith('.svg')) {
      return SvgPicture.asset(
        path,
        width: width,
        height: height,
        colorFilter: colorFilter,
        fit: fit ?? BoxFit.contain,
      );
    }

    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      color: color,
    );
  }
}
