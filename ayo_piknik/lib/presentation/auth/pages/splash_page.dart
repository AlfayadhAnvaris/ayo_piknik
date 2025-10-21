import 'package:ayo_piknik/data/datasources/auth_local_datasource.dart';
import 'package:ayo_piknik/gen/assets.gen.dart';
import 'package:ayo_piknik/presentation/auth/pages/login_page.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:ayo_piknik/presentation/extensions/build_context_ext.dart';
import 'package:ayo_piknik/presentation/home/pages/home_page.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Future<void> _checkAuthStatus() async {
    bool isAuthenticated = await Authlocaldatasource().isAuthDataExist();

    await Future.delayed(const Duration(seconds: 3));
    if (isAuthenticated) {
      final model = Authlocaldatasource().getAuthData();
      context.pushReplacement(HomePage());
    } else {
      context.push(LoginPage());
    }
  }

  @override
  void initState() {
    _checkAuthStatus();
    super.initState();
  }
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
