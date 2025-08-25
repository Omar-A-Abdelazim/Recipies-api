import 'package:flutter/material.dart';
import 'package:recipies/core/constant.dart';
import 'package:recipies/services/recipie_model.dart';
import 'package:recipies/features/details/recipe_details_page.dart';
import 'package:recipies/features/favorite/db_helper.dart';

class FavoritesView extends StatefulWidget {
  const FavoritesView({super.key});

  @override
  State<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<FavoritesView> {
  List<RecipieModel> favorites = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final dbHelper = DBHelper();
    favorites = await dbHelper.getFavorites();
    setState(() {
      isLoading = false;
    });
  }

  Future<void> _removeFavorite(RecipieModel recipe) async {
    final dbHelper = DBHelper();
    await dbHelper.deleteFavorite(recipe.title);
    await _loadFavorites(); // Reload the list
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (favorites.isEmpty) {
      return const Center(child: Text("No favorites yet"));
    }

    return GridView.builder(
      itemCount: favorites.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 0,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        final product = favorites[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RecipeDetailsPage(recipe: product),
              ),
            ).then(
              (_) => _loadFavorites(),
            ); // Reload after returning from details
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: SizeConstants.screenWidth! * 0.4,
                      height: 170,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              "assets/error.png",
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      product.title,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () => _removeFavorite(product),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
