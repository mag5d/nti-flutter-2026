import 'package:flutter/material.dart';
import 'package:food_app/app_color.dart';


class SearchField extends StatelessWidget {
  const SearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFFEDE4DA)),
    );
    return Material(
      type: MaterialType.transparency,
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: 'Search recipes...',
          hintStyle: const TextStyle(fontSize: 15, color: AppColors.secondary),
          prefixIcon: const Icon(Icons.search, color: AppColors.secondary),
          filled: true,
          fillColor: AppColors.surface,
          enabledBorder: border,
          focusedBorder: border,
        ),
      ),
    );
  }
}