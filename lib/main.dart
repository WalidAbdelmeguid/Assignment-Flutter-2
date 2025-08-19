import 'package:flutter/material.dart';
import 'bottom_navigation/bottom_nav_page.dart';
import 'bottom_navigation/favourite_page.dart';
import 'bottom_navigation/home_page.dart';
import 'bottom_navigation/setting_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BottomNAV(),
      routes: {
        "/Home": (context) => const HomeePage(),
        "/favourite": (context) => const FavouritePage(),
        "/setting": (context) => const SettingPage(),
      },
    );
  }
}
