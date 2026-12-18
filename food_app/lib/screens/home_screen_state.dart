
import 'package:flutter/material.dart';
import 'package:food_app/app_color.dart';
import 'package:food_app/data/recipe.dart';
import 'package:food_app/models/recipe.dart';
import 'package:food_app/screens/details_screen.dart';
import 'package:food_app/screens/home_screen.dart';
import 'package:food_app/widgets/bottom_nav.dart';
import 'package:food_app/widgets/category_chip.dart';
import 'package:food_app/widgets/home_header.dart';
import 'package:food_app/widgets/recipe_card.dart';
import 'package:food_app/widgets/search_field.dart';


class HomeScreenState extends State<HomeScreen> {
  static const categories = {'All': '🔥', 'Pizza': '🍕', 'Salad': '🥗', 'Dessert': '🍰'};
  String category = 'All';
  String query = '';

  Future<void> open(Recipe recipe) async {
    await Navigator.push(context,
        MaterialPageRoute(builder: (_) => DetailsScreen(recipe: recipe)));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final recipes = RecipeData.recipes
        .where((r) =>
            (category == 'All' || r.category == category) &&
            r.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return Scaffold(
      bottomNavigationBar: const BottomNav(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const HomeHeader(),
            const SizedBox(height: 18),
            SearchField(onChanged: (v) => setState(() => query = v)),
            const SizedBox(height: 18),
            SizedBox(
              height: 38,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final c in categories.entries)
                    CategoryChip(
                      label: '${c.value} ${c.key}',
                      selected: category == c.key,
                      onTap: () => setState(() => category = c.key),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Popular recipes',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.text)),
                GestureDetector(
                  onTap: () => setState(() => category = 'All'),
                  child: const Text('See all',
                      style: TextStyle(fontSize: 14, color: AppColors.primary)),
                ),
              ],
            ),
            const SizedBox(height: 14),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 163 / 200,
              children: [
                for (final r in recipes)
                  RecipeCard(
                    key: ValueKey(r.name),
                    recipe: r,
                    onTap: () => open(r),
                    onFavorite: () => setState(() => r.isFavorite = !r.isFavorite),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
