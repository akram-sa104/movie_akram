import 'package:flutter/material.dart';
import '../movie_detail_screen.dart';
import 'package:go_router/go_router.dart';

class MovieList extends StatelessWidget {
  final String title;
  final List<String> posters;

  const MovieList({
    super.key,
    required this.title,
    required this.posters,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: posters.length,
              itemBuilder: (context, index) {
                final poster = posters[index];
                final movieTitle = poster.split('/').last.split('.').first; // ambil nama dari file

                return GestureDetector(
                  onTap: () {
                    context.go('/detail/$title?poster=$poster');(
                      child: Hero(
                      tag: poster, 
                      child: Container(
                        width: 130,
                        margin: const EdgeInsets.only(left: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: AssetImage(poster),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                      context,
                      MaterialPageRoute(
                        builder: (context) => MovieDetailScreen(
                          title: movieTitle,
                          poster: poster,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 130,
                    margin: const EdgeInsets.only(left: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: AssetImage(poster),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}