import 'package:flutter/material.dart';

import '../models/difficulty.dart';
import '../models/performance_report.dart';
import '../screens/admin/admin_panel_screen.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_shell.dart';
import '../screens/onboarding_screen.dart';
import '../screens/quiz/category_screen.dart';
import '../screens/quiz/quiz_screen.dart';
import '../screens/quiz/result_screen.dart';
import '../screens/splash_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const home = '/home';
  static const quizCategories = '/quiz-categories';
  static const quiz = '/quiz';
  static const results = '/results';
  static const admin = '/admin';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(
      settings: settings,
      builder: (_) {
        switch (settings.name) {
          case splash:
            return const SplashScreen();
          case onboarding:
            return const OnboardingScreen();
          case login:
            return const LoginScreen();
          case register:
            return const RegisterScreen();
          case forgotPassword:
            return const ForgotPasswordScreen();
          case home:
            return const HomeShell();
          case quizCategories:
            return const CategoryScreen();
          case quiz:
            final args = settings.arguments;
            if (args is QuizLaunchArgs) {
              return QuizScreen(args: args);
            }
            return const QuizScreen(
              args: QuizLaunchArgs(
                categoryId: 'java',
                difficulty: Difficulty.medium,
              ),
            );
          case results:
            final report = settings.arguments;
            if (report is PerformanceReport) {
              return ResultScreen(report: report);
            }
            return const HomeShell();
          case admin:
            return const AdminPanelScreen();
          default:
            return const SplashScreen();
        }
      },
    );
  }
}

class QuizLaunchArgs {
  const QuizLaunchArgs({
    required this.categoryId,
    required this.difficulty,
  });

  final String categoryId;
  final Difficulty difficulty;
}
