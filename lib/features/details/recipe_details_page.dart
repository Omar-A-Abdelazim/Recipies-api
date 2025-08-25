import 'package:flutter/material.dart';
import 'package:recipies/services/recipie_model.dart';
import 'package:recipies/features/details/recipe_app_bar.dart';
import 'package:recipies/features/details/recipe_header.dart';
import 'package:recipies/features/details/recipe_info_row.dart';
import 'package:recipies/features/details/recipe_description.dart';
import 'package:recipies/features/details/ingredients_section.dart';
import 'package:recipies/features/favorite/db_helper.dart';

class RecipeDetailsPage extends StatefulWidget {
  final RecipieModel recipe;

  const RecipeDetailsPage({super.key, required this.recipe});

  @override
  State<RecipeDetailsPage> createState() => _RecipeDetailsPageState();
}

class _RecipeDetailsPageState extends State<RecipeDetailsPage> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkIfFavorite();
  }

  Future<void> _checkIfFavorite() async {
    final dbHelper = DBHelper();
    isFavorite = await dbHelper.isFavorite(widget.recipe.title);
    setState(() {});
  }

  Future<void> toggleFavorite() async {
    final dbHelper = DBHelper();
    if (isFavorite) {
      await dbHelper.deleteFavorite(widget.recipe.title);
    } else {
      await dbHelper.insertFavorite(widget.recipe);
    }
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: RecipeAppBar(
        onFavoritePressed: toggleFavorite,
        isFavorite: isFavorite,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RecipeHeader(recipe: widget.recipe),
            RecipeInfoRow(recipe: widget.recipe),
            RecipeDescription(summary: widget.recipe.summary),
            IngredientsSection(ingredients: widget.recipe.ingredients),
          ],
        ),
      ),
    );
  }
}
