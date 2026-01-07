import 'dart:async';
import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/features/authentication/signup_screen.dart';


import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        navigateToPage(context, SignUpScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppAssets.logo),
              13.sh,
              const MovingProgressLine(),
              13.sh,
              CustomText(
                text: 'Visitors Management System',
                fontSize: 13.07,
                fontWeight: FontWeight.w400,
                color: AppColors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Animated  progress line
class MovingProgressLine extends StatefulWidget {
  const MovingProgressLine({super.key});

  @override
  State<MovingProgressLine> createState() => _MovingProgressLineState();
}

class _MovingProgressLineState extends State<MovingProgressLine>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward(); 
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 212.42.w,
      height: 2.18.h,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 120 * _controller.value,
              height: 2.18,
              color: AppColors.app,
            ),
          );
        },
      ),
    );
  }
}
