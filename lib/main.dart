import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_app/pages/home_page.dart';
import 'package:quiz_app/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light 
          ? ThemeMode.dark 
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: lightMode,
      darkTheme: darkMode,
      themeMode: _themeMode,
      home: HomePage(toggleTheme: toggleTheme),
    );
  }
}
