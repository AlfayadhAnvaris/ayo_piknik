import 'package:ayo_piknik/gen/assets.gen.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Image.asset(
          Assets.images.logo.path,
          width: 280,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
