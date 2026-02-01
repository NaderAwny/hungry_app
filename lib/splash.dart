import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/view/login_view.dart';
import 'package:hungry/root.dart';

class SplashView extends StatefulWidget {
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  final AuthRepo authRepo = AuthRepo();
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();

    // ✅ أنيميشن كنترولر مدته 2.5 ثانية بس (خفيف جدًا)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // ✅ أنيميشن الشفافية
    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    // ✅ أنيميشن التكبير
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    // ✅ أنيميشن تحريك الصورة التحتانية لفوق
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward(); // نبدأ الأنيميشن
    _bootstrap();
  }

  @override
  void dispose() {
    _controller.dispose(); // تنظيف الأنيميشن من الميموري
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Gap(280),

            // 🎨 أنيميشن اللوجو
            FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Image.asset(
                  'assets/logo/hungry.png',
                  width: 270,
                  height: 70,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const Spacer(),

            // 🎨 أنيميشن الصورة التحتانية
            SlideTransition(
              position: _slideAnimation,
              child: Image.asset(
                'assets/splash/splash.png',
                width: 350,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _bootstrap() async {
    try {
      await Future.delayed(const Duration(milliseconds: 1200));
      await _checkLogin().timeout(const Duration(seconds: 8));
    } on TimeoutException catch (e) {
      debugPrint('Auto login timeout: $e');
      if (mounted) {
        _navigateTo(LoginView());
      }
    } catch (e) {
      debugPrint('Auto login failed: $e');
      if (mounted) {
        _navigateTo(LoginView());
      }
    }
  }

  Future<void> _checkLogin() async {
    final user = await authRepo.Autologin();
    if (!mounted) return;

    if (user != null) {
      _navigateTo(Root());
    } else {
      _navigateTo(LoginView());
    }
  }

  void _navigateTo(Widget destination) {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => destination),
    );
  }
}
