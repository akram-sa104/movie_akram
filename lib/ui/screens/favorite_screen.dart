import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  // Data film favorit (bisa nanti dikaitkan ke database lokal)
  List<Map<String, String>> favoriteMovies = [
    {'title': 'Nezha 2', 'poster': 'assets/images/NEZHA 2.jpg'},
    {'title': 'Kuasa Gelap', 'poster': 'assets/images/KUASA GELAP.jpg'},
    {'title': 'Lovely Runner', 'poster': 'assets/images/#lovelyrunner #선재업고튀어 #kdrama #graphicdesign….jpeg'},
  ];

  void _removeFavorite(int index) {
    final removed = favoriteMovies[index]['title'];
    setState(() {
      favoriteMovies.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$removed removed from favorites')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Your Favorites', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: favoriteMovies.isEmpty
          ? const Center(
              child: Text(
                'No favorites yet!',
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favoriteMovies.length,
              itemBuilder: (context, index) {
                final movie = favoriteMovies[index];
                return Dismissible(
                  key: Key(movie['title']!),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => _removeFavorite(index),
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    color: Colors.red,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: Card(
                    color: Colors.grey[900],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          movie['poster']!,
                          fit: BoxFit.cover,
                          width: 60,
                        ),
                      ),
                      title: Text(
                        movie['title']!,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      subtitle: const Text('Swipe left to remove', style: TextStyle(color: Colors.white70)),
                      trailing: const Icon(Icons.favorite, color: Colors.amber),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
