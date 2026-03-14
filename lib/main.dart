import 'package:flutter/material.dart';
import 'dart:async';
import 'package:elevia/splashscreen.dart'; // Corrected lowercase import
import 'package:elevia/DailyPlannerPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _showSplash = true;

  @override
  void initState() {
    super.initState();
    // Safe transition timer
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showSplash = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Elevia Daily Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF8BBD0)),
        useMaterial3: true,
        fontFamily: 'Georgia',
      ),
      // Use AnimatedSwitcher for a smooth, overflow-safe transition
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 800),
        child: _showSplash 
          ? const Splashscreen(key: ValueKey('splash')) 
          : const DailyPlannerPage(key: ValueKey('planner')),
      ),
    );
  }
}
