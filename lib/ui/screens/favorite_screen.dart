import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_akram/provider/favorite_provider.dart';

class FavoriteScreen extends ConsumerWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteProvider);

   if (favorites.isEmpty) {
  return Scaffold(
    appBar: AppBar(
      title: const Text(
        'Your Favorites',
        style: TextStyle(color: Colors.white),
      ),
      backgroundColor: const Color.fromARGB(255, 235, 6, 113),
    ),
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF0A0014),
            Color(0xFF2C003E),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: const Center(
          child: Text(
            'No favorites yet!',
            style: TextStyle(color: Colors.white70, fontSize: 18),
          ),
      ),
        ),
      );
    }

   return Scaffold(
  appBar: AppBar(
    title: const Text('Your Favorites', style: TextStyle(color: Colors.white)),
    backgroundColor: const Color.fromARGB(255, 232, 5, 122),
  ),
  body: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xFF0A0014),
          Color(0xFF2C003E),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
    ),
    
    child: ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final title = favorites.elementAt(index);

            return AnimatedOpacity(
        opacity: 1.0, // Anda bisa mengontrol ini dengan state jika ingin fade saat load
        duration: const Duration(milliseconds: 500), // [cite: 61]
        child: Card(
          color: Colors.white.withOpacity(0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: const Icon(Icons.movie, color: Colors.amber),
            title: Text(title, style: const TextStyle(color: Colors.white)),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () =>
                  ref.read(favoriteProvider.notifier).toggleFavorite(title),
            ),
            ),
          ),
        );
      },
    ),
  ),
);
  }
}
