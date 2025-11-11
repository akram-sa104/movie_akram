import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/movie.dart';
import '../ui/screens/movie_detail_screen.dart';

final favoriteProvider = StateNotifierProvider<FavoriteNotifier, Set<String>>((ref) {
  return FavoriteNotifier();
});

class FavoriteNotifier extends StateNotifier<Set<String>> {
  FavoriteNotifier() : super({});

  void toggleFavorite(String movieTitle) {
    if (state.contains(movieTitle)) {
      state = {...state}..remove(movieTitle);
    } else {
      state = {...state, movieTitle};
    }
  }

  bool isFavorite(String movieTitle) => state.contains(movieTitle);
}
