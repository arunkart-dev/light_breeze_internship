import 'package:flutter/material.dart';
import 'package:light_breeze_internship/core/constants/app_assets.dart';
import 'package:light_breeze_internship/core/utils/ui_utils.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen>
    with TickerProviderStateMixin {
  late AnimationController _boatController;
  late AnimationController _bubbleController;

  @override
  void initState() {
    super.initState();
    _boatController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _bubbleController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 800));

    _boatController.forward().then((_) => _bubbleController.forward());
  }

  @override
  void dispose() {
    _boatController.dispose();
    _bubbleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            bottom: 5, 
            left: 0,
            right: 0,
            child: Image.asset(
              AppAssets.arcBackground,
              fit: BoxFit.cover,
            ),
          ),

          _buildLanguageCloud(),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: CurvedAnimation(
                    parent: _bubbleController,
                    curve: Curves.elasticOut,
                  ),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Text(
                      "Select your language!",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(height: 80.h(context)),
                SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(-1.5, 0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: _boatController,
                      curve: Curves.easeOutBack,
                    ),
                  ),
                  child: Hero(
                    tag: 'main_char',
                    child: Image.asset(
                      AppAssets.hoppieBoat,
                      height: 180.h(context),
                    ),
                  ),
                ),
              ],
            ),
          ),

          _buildContinueButton(),
        ],
      ),
    );
  }

  Widget _buildLanguageCloud() {
    return const Stack(
      children: [
        Positioned(
          top: 60,
          left: 40,
          child: Text("हिन्दी",
              style: TextStyle(color: Colors.white38, fontSize: 22)),
        ),
        Positioned(
          top: 60,
          right: 40,
          child: Text("English",
              style: TextStyle(color: Colors.white54, fontSize: 22)),
        ),
        Positioned(
          top: 100,
          left: 30,
          child: Text("தமிழ்",
              style: TextStyle(color: Colors.white38, fontSize: 22)),
        ),
        Positioned(
          top: 100,
          right: 40,
          child: Text("తెలుగు",
              style: TextStyle(color: Colors.white38, fontSize: 22)),
        ),
      ],
    );
  }

  Widget _buildContinueButton() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.all(30.w(context)),
        child: ElevatedButton(
          onPressed: () {},
          child: const Text("Continue"),
        ),
      ),
    );
  }
}
