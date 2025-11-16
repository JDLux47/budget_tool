import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
        leading: Builder(
          builder:(builderContext){
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => AppDrawer.open(builderContext),
              tooltip: 'Меню',
            );
          },
        ),
      ),
      drawer: const AppDrawer(),
      body: const Center(child: Text('Это страница настроек')),
    );
  }
}