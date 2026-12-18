import 'package:flutter/material.dart';
import 'package:food_app/app_color.dart';
import '../models/ingredient.dart';


class IngredientTile extends StatelessWidget {
  const IngredientTile(this.ingredient, {super.key});

  final Ingredient ingredient;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Text(ingredient.emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(ingredient.name,
                style: const TextStyle(fontSize: 15, color: AppColors.text)),
          ),
          Text(ingredient.amount,
              style: const TextStyle(fontSize: 14, color: AppColors.secondary)),
        ],
      ),
    );
  }
}