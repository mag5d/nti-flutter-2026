import '../models/ingredient.dart';
import '../models/recipe.dart';

class RecipeData {
  static final recipes = <Recipe>[
    Recipe(
      name: 'Koshary', title: 'Egyptian Koshary', category: 'All',
      image: 'assets/images/drawables/koshary.png',
      heroImage: 'assets/images/drawables/koshary.png',
      minutes: 30, rating: 4.8, kcal: 450, people: 4,
      ingredients: const [
        Ingredient('🍚', 'Rice', '1 cup'),
        Ingredient('🍝', 'Pasta', '1 cup'),
        Ingredient('🫘', 'Lentils', '½ cup'),
        Ingredient('🧅', 'Fried onions', '2 pcs'),
      ],
    ),
    Recipe(
      name: 'Margherita', title: 'Pizza Margherita', category: 'Pizza',
      image: 'assets/images/drawables/margherita.png',
      minutes: 25, rating: 4.6, kcal: 600, people: 2,
      ingredients: const [
        Ingredient('🫓', 'Pizza dough', '1 pc'),
        Ingredient('🍅', 'Tomato sauce', '½ cup'),
        Ingredient('🧀', 'Mozzarella', '150 g'),
        Ingredient('🌿', 'Basil', '6 leaves'),
      ],
    ),
    Recipe(
      name: 'Greek Salad', title: 'Greek Salad', category: 'Salad',
      image: 'assets/images/drawables/greek_salad.png',
      minutes: 10, rating: 4.5, kcal: 220, people: 2,
      ingredients: const [
        Ingredient('🍅', 'Tomatoes', '3 pcs'),
        Ingredient('🥒', 'Cucumber', '1 pc'),
        Ingredient('🧀', 'Feta', '100 g'),
        Ingredient('🫒', 'Olives', '10 pcs'),
      ],
    ),
    Recipe(
      name: 'Chocolate Cake', title: 'Chocolate Cake', category: 'Dessert',
      image: 'assets/images/drawables/chocolate_cake.png',
      minutes: 60, rating: 4.9, kcal: 520, people: 8,
      ingredients: const [
        Ingredient('🌾', 'Flour', '2 cups'),
        Ingredient('🍫', 'Cocoa', '¾ cup'),
        Ingredient('🥚', 'Eggs', '3 pcs'),
        Ingredient('🍬', 'Sugar', '1½ cups'),
      ],
    ),
  ];
}
