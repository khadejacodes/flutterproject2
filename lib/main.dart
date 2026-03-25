import 'package:flutter/material.dart';
import 'home_page.dart'; // This import is crucial!

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  ThemeMode _themeMode = ThemeMode.light;
  void _updateTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tasbeeh Counter',
      
      // Define your Global Theme here
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.lightGreenAccent,
          brightness: Brightness.light,
        ),
        useMaterial3: true
      ),
      darkTheme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.lightGreenAccent,
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
    ),
      
      themeMode: _themeMode,
      // Point 'home' to your HomePage class from home_page.dart
      home: HomePage(
        onThemeChanged: _updateTheme,
        isDarkMode: _themeMode == ThemeMode.dark
      ), 
    );
  }  
}