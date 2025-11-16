import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Профиль'),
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
      body: const Center(child: Text('Это страница профиля')),
    );
  }
}