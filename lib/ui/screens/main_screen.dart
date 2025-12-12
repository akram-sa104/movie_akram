import 'package:flutter/material.dart';

import 'favorite_screen.dart';
import 'genre_screen.dart';
import 'home_screen.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  static final List<Widget> pages = [
    HomeScreen(),
    GenreScreen(),
    FavoriteScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final index = _getIndexFromLocation(context);

    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => _onTap(i, context),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Genre'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite'),
        ],
      ),
    );
  }

  int _getIndexFromLocation(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/genre')) return 1;
    if (location.startsWith('/favorite')) return 2;
    return 0;
  }

  void _onTap(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/genre');
        break;
      case 2:
        context.go('/favorite');
        break;
    }
  }
}
