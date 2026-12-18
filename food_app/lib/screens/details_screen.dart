import 'package:flutter/widgets.dart';
import 'package:food_app/models/recipe.dart';
import 'package:food_app/screens/details_screen_state.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, required this.recipe});

  final Recipe recipe;

  @override
  State<DetailsScreen> createState() => DetailsScreenState();
}