import 'package:flutter/material.dart';
import 'package:riverpod/riverpod.dart';

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, Set<int>>((ref) {
  return FavoritesNotifier();
});

class FavoritesNotifier extends StateNotifier<Set<int>> {
  FavoritesNotifier() : super({});

  void toggle(int id) {
    if (state.contains(id)) {
      state = state.where((i) => i != id).toSet();
    } else {
      state = {...state, id};
    }
  }

  bool isFavorite(int id) => state.contains(id);
}