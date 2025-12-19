 import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../provider/favorite_provider.dart';
import '../../models/movie.dart';


class MovieDetailScreen extends ConsumerWidget {
  final String title;
  final String poster;

  const MovieDetailScreen({
    super.key,
    required this.title,
    required this.poster,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteProvider);
    final isFavorite = favorites.contains(title);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {
              Share.share("Tonton film $title hanya di MovieApp 🎬");
            },
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Hero(
      tag: poster,
      child:Image.asset(poster, fit: BoxFit.cover, height: 400, width: double.infinity),
                ),
                Container(
                  height: 400,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black87],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
            Expanded(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOut, // [cite: 93]
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Padding(
                      padding: EdgeInsets.only(top: (1 - value) * 20), // Efek bergeser ke atas
                      child: child,
                    ),
                  );
                },
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

                  IconButton(
                    icon: AnimatedScale(
                    scale: isFavorite ? 1.2 : 1.0, 
                      duration: const Duration(milliseconds: 300), 
                      curve: Curves.bounceOut, 
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.pinkAccent,
                      size: 30,
                    ),
                    ),
                    onPressed: () {
                      ref.read(favoriteProvider.notifier).toggleFavorite(title);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isFavorite
                              ? 'Dihapus dari favorit 💔'
                              : 'Ditambahkan ke favorit ❤️'),
                          backgroundColor: Colors.pinkAccent,
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Rating dan Genre
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: const [
                  Icon(Icons.star, color: Colors.amber, size: 22),
                  SizedBox(width: 6),
                  Text(
                    "8.5/10",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(width: 20),
                  Icon(Icons.movie_filter, color: Colors.pinkAccent, size: 22),
                  SizedBox(width: 6),
                  Text(
                    "Action, Sci-Fi",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Sinopsis:\nFilm ini menceritakan tentang petualangan seorang pahlawan "
                "yang berjuang melawan kekuatan jahat demi menyelamatkan dunia. "
                "Dengan efek visual yang memukau dan jalan cerita yang menegangkan, "
                "film ini cocok untuk semua penggemar aksi dan petualangan futuristik.",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Memutar film... 🎬"),
                      backgroundColor: Colors.pinkAccent,
                    ),
                  );
                },
                icon: const Icon(Icons.play_arrow, color: Colors.white),
                label: const Text(
                  "Watch Now",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
