import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../widgets/meal_card.dart';
import '../widgets/state_views.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage _storage = FavoritesStorage();
  List<Meal> _favorites = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
    // Reload whenever a favorite is added or removed.
    FavoritesStorage.changes.addListener(_load);
  }

  @override
  void dispose() {
    FavoritesStorage.changes.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    final favorites = await _storage.loadFavorites();
    if (!mounted) return;
    setState(() {
      _favorites = favorites;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const LoadingView();
    if (_favorites.isEmpty) {
      return const MessageView(
        icon: Icons.favorite_border,
        message: 'No favorites yet.\nTap the heart on a recipe to save it.',
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
          child: Text(
            '${_favorites.length} saved recipes',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _favorites.length,
            itemBuilder: (context, index) =>
                MealCard(meal: _favorites[index]),
          ),
        ),
      ],
    );
  }
}
