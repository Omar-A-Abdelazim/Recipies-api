import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:recipies/services/recipie_model.dart';
import 'package:recipies/services/recipies_service.dart';
import 'package:recipies/features/details/recipe_details_page.dart';

class CustomSearchDelegate extends SearchDelegate {
  final RecipiesService _service = RecipiesService(Dio());
  List<RecipieModel> _allRecipes = [];
  bool _isLoading = true;
  String? _errorMessage;

  CustomSearchDelegate() {
    _loadRecipes();
  }

  // Load recipes from API
  Future<void> _loadRecipes() async {
    try {
      final recipesByCategory = await _service.getRecipesByCategory();
      _allRecipes = recipesByCategory['All Recipes'] ?? [];
      _isLoading = false;
    } catch (e) {
      _errorMessage = 'Failed to load recipes: $e';
      _isLoading = false;
    }
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return FutureBuilder(
      future: _loadRecipes(),
      builder: (context, snapshot) {
        if (_isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_errorMessage != null) {
          return Center(child: Text(_errorMessage!));
        }

        List<RecipieModel> matchQuery = _allRecipes
            .where(
              (recipe) =>
                  recipe.title.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();

        if (matchQuery.isEmpty) {
          return const Center(child: Text('No recipes found'));
        }

        return ListView.builder(
          itemCount: matchQuery.length,
          itemBuilder: (context, index) {
            var recipe = matchQuery[index];
            return ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  recipe.imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset('assets/error.png', width: 50, height: 50),
                ),
              ),
              title: Text(recipe.title),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecipeDetailsPage(recipe: recipe),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return FutureBuilder(
      future: _loadRecipes(),
      builder: (context, snapshot) {
        if (_isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_errorMessage != null) {
          return Center(child: Text(_errorMessage!));
        }

        List<RecipieModel> matchQuery = _allRecipes
            .where(
              (recipe) =>
                  recipe.title.toLowerCase().startsWith(query.toLowerCase()),
            )
            .toList();

        if (matchQuery.isEmpty) {
          return const Center(child: Text('No suggestions'));
        }

        return ListView.builder(
          itemCount: matchQuery.length,
          itemBuilder: (context, index) {
            var recipe = matchQuery[index];
            return ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  recipe.imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset('assets/error.png', width: 50, height: 50),
                ),
              ),
              title: Text(recipe.title),
              onTap: () {
                query = recipe.title;
                showResults(context);
              },
            );
          },
        );
      },
    );
  }
}
