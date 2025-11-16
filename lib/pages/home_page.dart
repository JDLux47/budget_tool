import 'package:budget_tool/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главная'),
        leading: Builder(
          builder: (builderContext) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => AppDrawer.open(builderContext),
              tooltip: 'Меню',
            );
          },
        ),
      ),
      drawer: const AppDrawer(),
      body: const Center(child: Text('Пустая страница')),
    );
  }
}
