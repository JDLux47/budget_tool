import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/profile_page.dart';
import '../pages/settings_page.dart';
import '../pages/graphics_page.dart';
import '../pages/import_page.dart';

class AppRouter {
  AppRouter();

  static const String homePage = '/';
  static const String profilePage = '/profile';
  static const String graphicsPage = '/graphics';
  static const String importPage = '/import';
  static const String settingsPage = '/settings';

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case homePage:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case profilePage:
        return MaterialPageRoute(builder: (_) => const ProfilePage());
      case graphicsPage:
        return MaterialPageRoute(builder: (_) => const GraphicsPage());
      case importPage:
        return MaterialPageRoute(builder: (_) => const ImportPage());
      case settingsPage:
        return MaterialPageRoute(builder: (_) => const SettingsPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('404')),
            body: Center(child: Text('Страница не найдена: ${settings.name}')),
          ),
        );
    }
  }
}