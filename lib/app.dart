import 'package:dew_mobile/src/core/navigation/singleton_data.dart';
import 'package:dew_mobile/src/core/theme/app_theme.dart';
import 'package:dew_mobile/src/core/theme/light_mode_theme.dart';
import 'package:dew_mobile/src/screens/splash_screen.dart';
import 'package:dew_mobile/src/shared/dismiss_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return DewApp();
  }
}

class DewApp extends StatefulWidget {
  const DewApp({super.key});

  @override
  State<DewApp> createState() => _DewAppState();
}

class _DewAppState extends State<DewApp> {
  @override
  void initState() {
    AppTheme().setThemeMode(ThemeMode.system);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (context, _) {
        return Consumer<AppTheme>(
          builder: (context, appTheme, _) {
            // final SystemUiOverlayStyle overlayStyle = context.isDarkMode
            //     ? SystemUiOverlayStyle.light
            //     : SystemUiOverlayStyle.dark;

            final SystemUiOverlayStyle overlayStyle = SystemUiOverlayStyle.dark;

            return AnnotatedRegion<SystemUiOverlayStyle>(
              value: overlayStyle,
              child: DismissKeyboard(
                child: MaterialApp(
                  title: 'Dew',
                  navigatorKey: SingletonData().navigationKey,
                  debugShowCheckedModeBanner: false,
                  // darkTheme: darkTheme,
                  theme: lightTheme,
                  themeMode: appTheme.themeMode,
                  home: SplashScreen(),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
