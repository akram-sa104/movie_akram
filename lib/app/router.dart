import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../ui/screens/main_screen.dart';
import '../ui/screens/movie_detail_screen.dart';
import '../ui/screens/genre_screen.dart';
import '../ui/screens/favorite_screen.dart';

final appRouter = GoRouter(
  routes: [
    // ROOT → MainScreen (berisi bottom navigation)
    GoRoute(
      path: '/',
      builder: (context, state) => const MainScreen(),
      routes: [
        // /genre
        GoRoute(
          path: 'genre',
          builder: (context, state) => const GenreScreen(),
        ),

        // /favorite
        GoRoute(
          path: 'favorite',
          builder: (context, state) => const FavoriteScreen(),
        ),

        // /detail/:title
        GoRoute(
          path: 'detail/:title',
          builder: (context, state) {
            final title = state.pathParameters['title']!;
            final poster = state.uri.queryParameters['poster']??'';
            return MovieDetailScreen(
              title: title,
              poster: poster,
            );
          },
        ),
      ],
    ),
  ],
);
