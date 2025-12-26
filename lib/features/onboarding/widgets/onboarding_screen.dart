import 'package:flutter/material.dart';
import 'package:light_breeze_internship/core/constants/app_assets.dart';
import 'package:light_breeze_internship/core/themes/app_theme.dart';
import 'package:light_breeze_internship/core/utils/ui_utils.dart';
import 'dart:math' as math;
import 'package:light_breeze_internship/features/selection/widgets/language_selection_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> with SingleTickerProviderStateMixin {
  late AnimationController _floatController;
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _data = [
    {"title": "AHOY!", "sub": "Welcome aboard!", "desc": "Learn Language as you sail through islands of adventure!", "char": AppAssets.hoppieOnboarding, "name": "HOPPIE"},
    {"title": "FOCUS!", "sub": "Your Mind!", "desc": "Master words, unlock treasures and level up your journey.", "char": AppAssets.mokshMeditate, "name": "MOKSH"},
    {"title": "PREPARE!", "sub": "For the Quest!", "desc": "Face tougher challenges and rise as a true warrior.", "char": AppAssets.mokshWarrior, "name": "MOKSH"},
    {"title": "JOURNEY!", "sub": "Awaits!", "desc": "", "char": AppAssets.hoppieOnboarding, "name": "LingoBreeze"},
  ];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this, 
      duration: const Duration(seconds: 2)
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemCount: _data.length,
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_data[index]["title"]!, style: Theme.of(context).textTheme.displayLarge),
                  Text(_data[index]["sub"]!, style: Theme.of(context).textTheme.headlineMedium),
                  SizedBox(height: 40.h(context)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40.w(context)),
                    child: Text(_data[index]["desc"]!, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge),
                  ),
                  SizedBox(height: 60.h(context)),
                  _buildAnimatedCharacter(index),
                  SizedBox(height: 20.h(context)),
                  Text(_data[index]["name"]!, style: const TextStyle(letterSpacing: 4, color: Colors.white70)),
                ],
              );
            },
          ),
          Positioned(bottom: 0, child: _buildBottomNavigation()),
        ],
      ),
    );
  }

  Widget _buildAnimatedCharacter(int index) {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 10 * math.sin(_floatController.value * 2 * math.pi)),
          child: Hero(
            tag: 'main_char',
            child: Image.asset(_data[index]["char"]!, height: 220.h(context)),
          ),
        );
      },
    );
  }

  Widget _buildBottomNavigation() {
    bool isLastPage = _currentPage == _data.length - 1;
    return CustomPaint(
      painter: ArcPainter(),
      size: Size(UiUtils.screenWidth(context), 160.h(context)),
      child: Container(
        width: UiUtils.screenWidth(context),
        height: 160.h(context),
        alignment: Alignment.center,
        child: isLastPage 
          ? ElevatedButton(
              style: ElevatedButton.styleFrom(fixedSize: Size(200.w(context), 50.h(context))),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguageSelectionScreen())),
              child: const Text("Lets Get Started"),
            )
          : GestureDetector(
              onTap: () => _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeOut),
              child: const CircleAvatar(
                radius: 35,
                backgroundColor: AppTheme.lingoGreen,
                child: Icon(Icons.arrow_forward, color: Colors.white, size: 30),
              ),
            ),
      ),
    );
  }
}

class ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = AppTheme.lingoGreen..style = PaintingStyle.fill;
    Path path = Path();
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width / 2, -20, size.width, size.height);
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}