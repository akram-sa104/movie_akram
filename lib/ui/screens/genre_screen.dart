import 'package:flutter/material.dart';

class GenreScreen extends StatefulWidget {
  const GenreScreen({super.key});

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {
  String? selectedGenre;

  // Daftar genre
  final List<Map<String, dynamic>> genres = const [
    {'name': 'Action', 'icon': Icons.sports_rounded, 'color': Colors.red},
    {'name': 'Adventure', 'icon': Icons.landscape_rounded, 'color': Colors.orange},
    {'name': 'Comedy', 'icon': Icons.sentiment_satisfied_alt_rounded, 'color': Colors.yellow},
    {'name': 'Drama', 'icon': Icons.theater_comedy_rounded, 'color': Colors.purple},
    {'name': 'Horror', 'icon': Icons.bloodtype_rounded, 'color': Color.fromARGB(255, 55, 13, 206)},
    {'name': 'Romance', 'icon': Icons.favorite, 'color': Colors.pink},
    {'name': 'Animation', 'icon': Icons.animation_rounded, 'color': Colors.blue},
    {'name': 'Sci-Fi', 'icon': Icons.science_rounded, 'color': Colors.green},
  ];

  // Data film berdasarkan genre
  final Map<String, List<Map<String, String>>> moviesByGenre = {
    'Action': [
      {'title': 'Avengers', 'poster': 'assets/images/AVENGERS.jpg'},
      {'title': 'Nezha 2', 'poster': 'assets/images/NEZHA 2.jpg'},
    ],
    'Horror': [
      {'title': 'Kuasa Gelap', 'poster': 'assets/images/KUASA GELAP.jpg'},
      {'title': 'Muslihat', 'poster': 'assets/images/MUSLIHAT.jpg'},
    ],
    'Romance': [
      {'title': 'Lovely Runner', 'poster': 'assets/images/#lovelyrunner #선재업고튀어 #kdrama #graphicdesign….jpeg'},
      {'title': 'Alice in Wonderland', 'poster': 'assets/images/A sequel to the movie, Through the Looking-Glass….jpeg'},
    ],
    'Animation': [
      {'title': 'Jumbo', 'poster': 'assets/images/JUMBO.jpg'},
      {'title': 'Demon Slayer', 'poster': 'assets/images/DEMON SLAYER.jpg'},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final genreList = genres;
    final movieList = selectedGenre != null ? moviesByGenre[selectedGenre] ?? [] : [];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          selectedGenre == null ? 'Select a Genre' : '$selectedGenre Movies',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        leading: selectedGenre != null
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => setState(() => selectedGenre = null),
              )
            : null,
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: selectedGenre == null
            ? GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: genreList.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemBuilder: (context, index) {
                  final genre = genreList[index];
                  return InkWell(
                    onTap: () => setState(() => selectedGenre = genre['name']),
                    child: Container(
                      decoration: BoxDecoration(
                        color: genre['color'].withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: genre['color'], width: 1.5),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(genre['icon'], color: genre['color'], size: 50),
                          const SizedBox(height: 10),
                          Text(
                            genre['name'],
                            style: TextStyle(
                              color: genre['color'],
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: movieList.length,
                itemBuilder: (context, index) {
                  final movie = movieList[index];
                  return Card(
                    color: Colors.grey[900],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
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
                      subtitle: const Text('Tap to add to Favorite', style: TextStyle(color: Colors.white70)),
                      trailing: const Icon(Icons.favorite_border, color: Colors.amber),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${movie['title']} added to favorites!')),
                        );
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
