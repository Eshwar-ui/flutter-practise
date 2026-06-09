import 'package:app_1/calculator_app.dart';
import 'package:app_1/home.dart';
import 'package:app_1/navigation/bottom_nav_page.dart';
import 'package:app_1/navigation/tabbar_nav_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: CalculatorScreen(),
      // home: BottomNavExample(),
      // home: TabBarExample(),
      home: Home(),
    );
  }
}
