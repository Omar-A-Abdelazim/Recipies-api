import 'package:flutter/material.dart';
import 'package:recipies/core/constant.dart';
import 'package:recipies/services/recipie_model.dart';

class RecipeHeader extends StatelessWidget {
  final RecipieModel recipe;

  const RecipeHeader({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(
          recipe.imageUrl,
          width: double.infinity,
          height: 270,
          fit: BoxFit.fill,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset("assets/error.png", fit: BoxFit.cover);
          },
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            recipe.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: kMainColor,
            ),
          ),
        ),
      ],
    );
  }
}
