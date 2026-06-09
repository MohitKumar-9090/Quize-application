import 'dart:async';

import 'package:flutter/material.dart';

import '../app/app_routes.dart';
import '../app/app_state.dart';
import '../core/constants/app_copy.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );

    _fadeController.forward();
    _timer = Timer(const Duration(seconds: 3), () async {
      if (!mounted) return;
      final autoLogin = await AppState.authController.checkAutoLogin();
      if (!mounted) return;
      if (autoLogin) {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final logoSize = (screen.shortestSide * 0.3).clamp(104.0, 138.0);
    final badgeSize = (logoSize * 0.28).clamp(28.0, 38.0);

    return Scaffold(
      backgroundColor: const Color(0xFF1D4ED8),
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF2563EB),
                Color(0xFF6D28D9),
                Color(0xFF111827),
              ],
            ),
          ),
          child: SafeArea(
            child: SizedBox.expand(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screen.width * 0.08,
                    vertical: screen.height * 0.04,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Spacer(),
                      Hero(
                        tag: 'smart-quiz-logo',
                        child: _SmartQuizLogo(
                          logoSize: logoSize,
                          badgeSize: badgeSize,
                        ),
                      ),
                      SizedBox(height: screen.height * 0.04),
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          AppCopy.appName,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0,
                              ),
                        ),
                      ),
                      SizedBox(height: screen.height * 0.012),
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          AppCopy.tagline,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.white.withOpacity(0.9),
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                      SizedBox(height: screen.height * 0.024),
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          AppCopy.builder,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ),
                      const Spacer(),
                      SizedBox.square(
                        dimension: (screen.shortestSide * 0.1).clamp(36.0, 46.0),
                        child: const CircularProgressIndicator(
                          strokeWidth: 3.5,
                          color: Colors.white,
                          backgroundColor: Colors.white24,
                        ),
                      ),
                      SizedBox(height: screen.height * 0.025),
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          'Preparing your dashboard',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.white.withOpacity(0.82),
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SmartQuizLogo extends StatelessWidget {
  const _SmartQuizLogo({
    required this.logoSize,
    required this.badgeSize,
  });

  final double logoSize;
  final double badgeSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: logoSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white.withOpacity(0.35)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.22),
                  blurRadius: 30,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: SizedBox.expand(
              child: Padding(
                padding: EdgeInsets.all(logoSize * 0.16),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
          Icon(
            Icons.school,
            size: logoSize * 0.46,
            color: const Color(0xFF2563EB),
          ),
          Positioned(
            right: logoSize * 0.16,
            bottom: logoSize * 0.17,
            child: SizedBox.square(
              dimension: badgeSize,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0xFF7C3AED),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Icon(
                  Icons.question_mark,
                  size: badgeSize * 0.6,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            left: logoSize * 0.18,
            bottom: logoSize * 0.18,
            child: Icon(
              Icons.menu_book,
              size: badgeSize * 0.9,
              color: const Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }
}
