import 'package:dew_mobile/src/screens/dashboard/sounds_screen/sounds_screen.dart';
import 'package:dew_mobile/src/screens/dashboard/home_screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:native_glass_navbar/native_glass_navbar.dart';

class BaseViewScreen extends StatefulWidget {
  const BaseViewScreen({super.key});
  static const routeName = '/bottom-base-view';

  @override
  State<BaseViewScreen> createState() => _BaseViewScreenState();
}

class _BaseViewScreenState extends State<BaseViewScreen> {
  int currentIndex = 0;

  final pages = const [HomeDemoPage(), SoundsScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: NativeGlassNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        tabs: const [
          NativeGlassNavBarItem(label: 'Home', symbol: 'house.fill'),
          NativeGlassNavBarItem(label: 'Sounds', symbol: 'headphones'),
        ],
        fallback: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) => setState(() => currentIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.headphones),
              label: 'Sounds',
            ),
          ],
        ),
      ),
    );
  }
}
