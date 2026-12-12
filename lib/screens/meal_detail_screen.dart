import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/net_image.dart';
import '../widgets/state_views.dart';

class MealDetailScreen extends StatefulWidget {
  /// A meal with at least id, name and thumb. Full details are fetched here.
  final Meal meal;

  const MealDetailScreen({super.key, required this.meal});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();
  late Future<Meal> _future;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _future = _api.fetchMealDetail(widget.meal.id);
    _loadFavorite();
  }

  Future<void> _loadFavorite() async {
    final fav = await _storage.isFavorite(widget.meal.id);
    if (!mounted) return;
    setState(() {
      _isFavorite = fav;
    });
  }

  void _retry() {
    setState(() {
      _future = _api.fetchMealDetail(widget.meal.id);
    });
  }

  Future<void> _toggleFavorite(Meal meal) async {
    final nowFavorite = await _storage.toggleFavorite(meal);
    if (!mounted) return;
    setState(() {
      _isFavorite = nowFavorite;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(nowFavorite
            ? 'Added to favorites'
            : 'Removed from favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Meal>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            appBar: AppBar(title: Text(widget.meal.name)),
            body: const LoadingView(),
          );
        }
        if (snapshot.hasError || snapshot.data == null) {
          return Scaffold(
            appBar: AppBar(title: Text(widget.meal.name)),
            body: ErrorView(onRetry: _retry),
          );
        }
        return _buildDetail(context, snapshot.data!);
      },
    );
  }

  Widget _buildDetail(BuildContext context, Meal meal) {
    final theme = Theme.of(context);
    final paragraphs = (meal.instructions ?? '')
        .split('\n')
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(4),
              child: IconButton.filledTonal(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(4),
                child: IconButton.filledTonal(
                  icon: Icon(
                      _isFavorite ? Icons.favorite : Icons.favorite_border),
                  onPressed: () => _toggleFavorite(meal),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: NetImage(
                  url: meal.thumb, width: double.infinity, height: 320),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meal.name, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.category_outlined, size: 18),
                        label: Text(meal.category ?? 'Unknown'),
                      ),
                      Chip(
                        avatar: const Icon(Icons.public, size: 18),
                        label: Text(meal.area ?? 'Unknown'),
                      ),
                      Chip(
                        avatar: const Icon(Icons.list, size: 18),
                        label: Text('${meal.ingredients.length} ingredients'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text('Ingredients', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: Column(
                        children: meal.ingredients.map((ing) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Icon(Icons.check_circle_outline,
                                    size: 20,
                                    color: theme.colorScheme.primary),
                                const SizedBox(width: 12),
                                Expanded(child: Text(ing.name)),
                                Text(ing.measure,
                                    style: theme.textTheme.bodySmall),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Instructions', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  ...paragraphs.map(
                    (p) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(p, style: theme.textTheme.bodyLarge),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
