import 'package:flutter_riverpod/flutter_riverpod.dart';

final favoriteProvider = StateNotifierProvider<FavoriteNotifier, Set<String>>((
  ref,
) {
  return FavoriteNotifier();
});

class FavoriteNotifier extends StateNotifier<Set<String>> {
  FavoriteNotifier() : super({});

  void toggle(String name) {
    if (state.contains(name)) {
      state = {...state}..remove(name);
    } else {
      state = {...state, name};
    }
  }

  bool isFavorite(String name) => state.contains(name);
}
