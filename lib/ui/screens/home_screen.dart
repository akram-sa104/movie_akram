import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'widgets/movie_list.dart';
import 'package:carousel_slider/carousel_slider.dart' as cs;
import 'movie_detail_screen.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = ''; // untuk menyimpan teks pencarian

  // Data gambar film
  final List<Map<String, String>> movieData = const [
    {'title': 'NEZHA 2', 'poster': 'assets/images/NEZHA 2.jpg'},
    {'title': 'MUSLIHAT', 'poster': 'assets/images/MUSLIHAT.jpg'},
    {'title': 'JUMBO', 'poster': 'assets/images/JUMBO.jpg'},
    {'title': 'DEMON SLAYER', 'poster': 'assets/images/DEMON SLAYER.jpg'},
    {'title': 'KUASA GELAP', 'poster': 'assets/images/KUASA GELAP.jpg'},
    {'title': 'AVENGERS', 'poster': 'assets/images/AVENGERS.jpg'},
  ];

  final List<String> trendingPosters = const [
    'assets/images/SEWU DINO.jpg',
    'assets/images/NEZHA 2.jpg',
    'assets/images/MUSLIHAT.jpg',
    'assets/images/KUASA GELAP.jpg',
    'assets/images/JUMBO.jpg',
    'assets/images/top gun.jpg',
    'assets/images/the raid.jpg',
    'assets/images/mission impossible.jpg',
    'assets/images/the lord of the rings.jpeg',
    'assets/images/pirates of the caribbean.jpeg',
    'assets/images/jumanji.jpeg',
  ];

  final List<String> popularPosters = const [
    'assets/images/AVENGERS.jpg',
    'assets/images/JALAN PULANG.jpg',
    'assets/images/In theaters August 2, 2019.jpeg',
    'assets/images/DEMON SLAYER.jpg',
    'assets/images/the dark knight.jpg',
    'assets/images/mad max fury road.jpg',
    'assets/images/gladiator.jpg',
    'assets/images/National Treasure Edge of History Poster.jpeg',
    'assets/images/The Revenant (2015).jpeg',
    'assets/images/Indiana Jones and the Last Crusade.jpeg',
  ];

  final List<String> topRatedPosters = const [
    'assets/images/f6640f22-4436-40d7-a23d-f1e6de5c1f62.jpeg',
    'assets/images/A sequel to the movie, Through the Looking-Glass….jpeg',
    'assets/images/©2017 by Yukari  buat yang suka nonton film_drama….jpeg',
    'assets/images/#lovelyrunner #선재업고튀어 #kdrama #graphicdesign….jpeg',
    'assets/images/john wick 4.jpg',
    'assets/images/extraction.jpg',
    'assets/images/The Jungle Book (2016).jpeg',
    'assets/images/uncharted.jpg',
    'assets/images/the hobbit an unexpected journey.jpeg',
    'assets/images/life of pi.jpeg',
  ];

  @override
  Widget build(BuildContext context) {
    // Filter movieData sesuai query
    final filteredMovies = movieData
        .where((movie) =>
            movie['title']!.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Watchlix', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 237, 4, 113),
        elevation: 0,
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

    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
            // 🔍 Input Search
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search movies...',
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // Jika user sedang mencari
            if (searchQuery.isNotEmpty)
              filteredMovies.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(
                        child: Text(
                          'No movies found 😢',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filteredMovies.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 0.7,
                        ),
                        itemBuilder: (context, index) {
                          final movie = filteredMovies[index];
                          return _buildMovieCard(
                              movie['poster']!, movie['title']!);
                        },
                      ),
                    )

            // Jika tidak sedang mencari → tampilkan halaman utama
            else ...[
              const Padding(
                padding: EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
                child: Text(
                  'Movie Reels',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              cs.CarouselSlider(
                options: cs.CarouselOptions(
                  height: 400,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.9,
                  autoPlayInterval: const Duration(seconds: 3),
                  autoPlayAnimationDuration: const Duration(milliseconds: 800),
                  enableInfiniteScroll: true,
                ),
                items: movieData.map((movie) {
                  return Builder(
                    builder: (BuildContext context) {
                      return _buildMovieCard(
                          movie['poster']!, movie['title']!);
                    },
                  );
                }).toList(),
              ),

              MovieList(title: 'Trending', posters: trendingPosters),
              MovieList(title: 'Popular', posters: popularPosters),
              MovieList(title: 'Top Rated', posters: topRatedPosters),
            ],
          ],
        ),
      ),
    ),
    );
  }

  // Widget Pembantu untuk Card Film
   Widget _buildMovieCard(String imageUrl, String title) {
    return GestureDetector(
      onTap: () {
        // Navigasi ke halaman detail
         context.go('/detail/$title?poster=$imageUrl');(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(
              title: title,
              poster: imageUrl,
            ),
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.0),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(imageUrl, fit: BoxFit.cover),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Colors.black87],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.5, 1.0],
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Play Now',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
