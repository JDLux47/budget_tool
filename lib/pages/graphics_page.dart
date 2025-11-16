import 'package:budget_tool/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class GraphicsPage extends StatelessWidget {
  const GraphicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Графики'),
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