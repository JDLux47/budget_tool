import 'package:budget_tool/router/router.dart';
import 'package:budget_tool/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // единый роутер
  static final AppRouter _router = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu Navigation Demo',
      theme: AppTheme.darkTheme,
      initialRoute: AppRouter.homePage,
      onGenerateRoute: _router.onGenerateRoute,
    );
  }
}