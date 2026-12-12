import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

/// Saves favorite meals on the device with shared_preferences.
class FavoritesStorage {
  static const String _key = 'favorites';

  /// Increases every time favorites change, so the Favorites screen can reload.
  static final ValueNotifier<int> changes = ValueNotifier<int>(0);

  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    return saved.map((s) => Meal.fromJson(jsonDecode(s))).toList();
  }

  Future<bool> isFavorite(String id) async {
    final favorites = await loadFavorites();
    return favorites.any((m) => m.id == id);
  }

  /// Adds the meal if missing, removes it if present.
  /// Returns true if the meal is now a favorite.
  Future<bool> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await loadFavorites();
    final exists = favorites.any((m) => m.id == meal.id);
    if (exists) {
      favorites.removeWhere((m) => m.id == meal.id);
    } else {
      favorites.add(meal);
    }
    await prefs.setStringList(
      _key,
      favorites.map((m) => jsonEncode(m.toJson())).toList(),
    );
    changes.value++;
    return !exists;
  }
}
