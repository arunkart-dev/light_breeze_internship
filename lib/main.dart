import 'package:flutter/material.dart';
import 'package:light_breeze_internship/core/themes/app_theme.dart';
import 'package:light_breeze_internship/features/onboarding/widgets/onboarding_screen.dart';

void main() {
  runApp(const LingoBreezeApp());
}

class LingoBreezeApp extends StatelessWidget {
  const LingoBreezeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LingoBreeze Onboarding',
      theme: AppTheme.darkTheme, 
      home: const OnboardingScreen(),
    );
  }
}