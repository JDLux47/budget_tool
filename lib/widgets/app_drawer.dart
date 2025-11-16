import 'package:flutter/material.dart';
import '../router/router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  // Статический метод для открытия меню справа
  static void open(BuildContext context) {
    final scaffoldState = Scaffold.maybeOf(context);
    scaffoldState?.openDrawer();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const DrawerHeader(
              child: Text('Меню', style: TextStyle(fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Главная'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushNamedAndRemoveUntil(
                  AppRouter.homePage,
                      (route) => false,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Профиль'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushNamed(AppRouter.profilePage);
              },
            ),
            ListTile(
              leading: const Icon(Icons.pie_chart),
              title: const Text('Графики'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushNamed(AppRouter.graphicsPage);
              },
            ),
            ListTile(
              leading: const Icon(Icons.insert_drive_file),
              title: const Text('Импорт'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushNamed(AppRouter.importPage);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Настройки'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushNamed(AppRouter.settingsPage);
              },
            )
          ],
        ),
      ),
    );
  }
}