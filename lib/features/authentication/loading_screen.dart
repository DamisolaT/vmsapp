import 'dart:async';
import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';

import 'package:vmsmobileapplication/features/dashboard/screen/dashboard_sceen.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();

    
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        navigateToPage(context, DashboardScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: AppColors.white,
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
    )..forward(); // animate once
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
