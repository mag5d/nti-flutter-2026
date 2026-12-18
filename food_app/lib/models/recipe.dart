import 'package:food_app/models/ingredient.dart';

class Recipe {
  Recipe({
    required this.name,
    required this.title,
    required this.category,
    required this.image,
    required this.minutes,
    required this.rating,
    required this.kcal,
    required this.people,
    required this.ingredients,
    String? heroImage,
  }) : heroImage = heroImage ?? image;

  final String name, title, category, image, heroImage;
  final int minutes, kcal, people;
  final double rating;
  final List<Ingredient> ingredients;
  bool isFavorite = false;
}
