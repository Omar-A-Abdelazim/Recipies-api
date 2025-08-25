import 'package:dio/dio.dart';
import 'package:html/parser.dart';
import 'recipie_model.dart';

class RecipiesService {
  final Dio dio;
  RecipiesService(this.dio);
  final String apiKey = "aed151b481c548e9aaf97b98834ca290";

  String _cleanHtml(String htmlString) {
    final document = parse(htmlString);
    final cleanedText = document.body?.text ?? htmlString;
    final sentences = cleanedText.split('. ');
    return sentences.take(2).join('. ') + (sentences.length > 2 ? '.' : '');
  }

  Future<Map<String, List<RecipieModel>>> getRecipesByCategory() async {
    final categories = ['main course', 'breakfast', 'lunch', 'dinner'];
    Map<String, List<RecipieModel>> categorizedRecipes = {
      'All Recipes': [],
      'Breakfast': [],
      'Lunch': [],
      'Dinner': [],
    };

    for (String category in categories) {
      try {
        final response = await dio.get(
          'https://api.spoonacular.com/recipes/complexSearch',
          queryParameters: {
            'apiKey': apiKey,
            'number': 5, // قللنا العدد لتوفير النقاط
            'addRecipeInformation': true,
            if (category != 'main course') 'type': category,
          },
        );

        final List results = response.data['results'] ?? [];

        String categoryKey = category == 'main course'
            ? 'All Recipes'
            : category == 'breakfast'
            ? 'Breakfast'
            : category == 'lunch'
            ? 'Lunch'
            : 'Dinner';

        for (var recipe in results) {
          List<String> ingredients = [];
          // لو extendedIngredients مش موجودة، نجيبها من /information
          if (recipe['extendedIngredients'] == null ||
              (recipe['extendedIngredients'] as List).isEmpty) {
            try {
              final ingredientResponse = await dio.get(
                'https://api.spoonacular.com/recipes/${recipe['id']}/information',
                queryParameters: {'apiKey': apiKey, 'includeNutrition': false},
              );
              ingredients =
                  (ingredientResponse.data['extendedIngredients']
                          as List<dynamic>?)
                      ?.map((ingredient) {
                        return ingredient['original'] as String? ??
                            'Unknown ingredient';
                      })
                      .toList() ??
                  ['Ingredients not available'];
            } catch (e) {
              ingredients = ['Ingredients not available'];
            }
          } else {
            ingredients =
                (recipe['extendedIngredients'] as List<dynamic>?)?.map((
                  ingredient,
                ) {
                  return ingredient['original'] as String? ??
                      'Unknown ingredient';
                }).toList() ??
                ['Ingredients not available'];
          }
          categorizedRecipes[categoryKey]!.add(
            RecipieModel(
              title: recipe['title'] ?? 'No title',
              imageUrl: recipe['image'] ?? 'https://via.placeholder.com/150',
              summary: _cleanHtml(
                recipe['summary'] ?? 'No description available',
              ),
              ingredients: ingredients,
              readyInMinutes: recipe['readyInMinutes'] ?? 0,
            ),
          );
        }
      } catch (e) {
        String categoryKey = category == 'main course'
            ? 'All Recipes'
            : category == 'breakfast'
            ? 'Breakfast'
            : category == 'lunch'
            ? 'Lunch'
            : 'Dinner';
        categorizedRecipes[categoryKey] = [];
      }
    }

    return categorizedRecipes;
  }
}
