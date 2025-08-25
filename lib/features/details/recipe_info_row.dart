import 'package:flutter/material.dart';
import 'package:recipies/core/constant.dart';
import 'package:recipies/services/recipie_model.dart';

class RecipeInfoRow extends StatelessWidget {
  final RecipieModel recipe;

  const RecipeInfoRow({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Easy',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Column(
            children: [
              const Icon(Icons.timer, color: kMainColor),
              Text('${recipe.readyInMinutes} min'),
            ],
          ),
          Column(
            children: [
              Text(
                '${recipe.ingredients.length}',
                style: TextStyle(
                  color: kMainColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text('ingredients'),
            ],
          ),
        ],
      ),
    );
  }
}
