import 'package:flutter/material.dart';

import '../models/category.dart';
import '../services/meal_api.dart';
import '../widgets/net_image.dart';
import '../widgets/state_views.dart';
import 'meal_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MealApi _api = MealApi();
  late Future<List<Category>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.fetchCategories();
  }

  void _retry() {
    setState(() {
      _future = _api.fetchCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Category>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const LoadingView();
        }
        if (snapshot.hasError) {
          return ErrorView(onRetry: _retry);
        }
        final categories = snapshot.data ?? [];
        if (categories.isEmpty) {
          return const MessageView(
              icon: Icons.restaurant_menu, message: 'No categories found.');
        }
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealListScreen(category: category),
                    ),
                  );
                },
                child: Column(
                  children: [
                    Expanded(
                      child: NetImage(
                        url: category.thumb,
                        width: double.infinity,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        category.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
