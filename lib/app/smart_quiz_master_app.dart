import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'app_routes.dart';
import 'app_state.dart';

class SmartQuizMasterApp extends StatelessWidget {
  const SmartQuizMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.themeController,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SMART QUIZ',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: AppState.themeController.themeMode,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        );
      },
    );
  }
}
