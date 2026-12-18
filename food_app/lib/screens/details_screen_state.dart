
import 'package:flutter/material.dart';
import 'package:food_app/app_color.dart';
import 'package:food_app/screens/details_screen.dart';
import 'package:food_app/widgets/info_box.dart';
import 'package:food_app/widgets/ingredient_tile.dart';
import 'package:food_app/widgets/square_button.dart';


class DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final r = widget.recipe;
    final top = MediaQuery.paddingOf(context).top + 8;
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Image.asset(r.heroImage, height: 340, width: double.infinity, fit: BoxFit.cover),
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 310),
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(r.title,
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.text)),
                  const SizedBox(height: 18),
                  Wrap(spacing: 10, runSpacing: 10, children: [
                    InfoBox('⏱️', '${r.minutes} min'),
                    InfoBox('🔥', '${r.kcal} kcal'),
                    InfoBox('👥', '${r.people} people'),
                  ]),
                  const SizedBox(height: 18),
                  const Text('Ingredients',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.text)),
                  const SizedBox(height: 14),
                  for (final i in r.ingredients) IngredientTile(i),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Happy cooking! 👨‍🍳'))),
                      child: const Text('Start cooking',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: top,
              left: 20,
              child: SquareButton(
                icon: Icons.arrow_back,
                onTap: () => Navigator.pop(context),
              ),
            ),
            Positioned(
              top: top,
              right: 20,
              child: SquareButton(
                icon: r.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
                onTap: () => setState(() => r.isFavorite = !r.isFavorite),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
