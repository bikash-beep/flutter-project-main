/// One ingredient with its measure, e.g. name "Olive Oil", measure "1 tbs".
class Ingredient {
  final String name;
  final String measure;

  Ingredient(this.name, this.measure);
}

class Meal {
  final String id;
  final String name;
  final String thumb;
  final String? category;
  final String? area;
  final String? instructions;
  final List<Ingredient> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.thumb,
    this.category,
    this.area,
    this.instructions,
    this.ingredients = const [],
  });

  /// Works for both short results (filter.php: id, name, thumb only)
  /// and full results (lookup.php / search.php / random.php).
  factory Meal.fromJson(Map<String, dynamic> json) {
    // Ingredients come as 20 separate fields. Keep only the non-empty ones.
    final ingredients = <Ingredient>[];
    for (int i = 1; i <= 20; i++) {
      final name = json['strIngredient$i']?.toString().trim() ?? '';
      final measure = json['strMeasure$i']?.toString().trim() ?? '';
      if (name.isNotEmpty) {
        ingredients.add(Ingredient(name, measure));
      }
    }

    return Meal(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? '',
      thumb: json['strMealThumb']?.toString() ?? '',
      category: json['strCategory']?.toString(),
      area: json['strArea']?.toString(),
      instructions: json['strInstructions']?.toString(),
      ingredients: ingredients,
    );
  }

  /// Only the short fields are saved in favorites.
  Map<String, dynamic> toJson() => {
        'idMeal': id,
        'strMeal': name,
        'strMealThumb': thumb,
      };
}
