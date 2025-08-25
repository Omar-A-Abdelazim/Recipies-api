import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:recipies/features/home/product_list_view_body.dart';
import 'package:recipies/services/recipie_model.dart';
import 'package:recipies/services/recipies_service.dart';

class ProductsSection extends StatefulWidget {
  final int selectedIndex;
  const ProductsSection({super.key, required this.selectedIndex});

  @override
  State<ProductsSection> createState() => _ProductsSectionState();
}

class _ProductsSectionState extends State<ProductsSection> {
  Map<String, List<RecipieModel>> products = {};
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  Future<void> loadRecipes() async {
    try {
      final service = RecipiesService(Dio());
      final recipes = await service.getRecipesByCategory();
      if (mounted) {
        // Check if the widget is still in the tree
        setState(() {
          products = recipes;
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        // Check if the widget is still in the tree
        setState(() {
          isLoading = false;
          errorMessage = e.toString().contains('402')
              ? 'API limit reached. Please try again tomorrow or use a new API key.'
              : 'Failed to load recipes: $e';
        });
      }
    }
  }

  @override
  void didUpdateWidget(ProductsSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      setState(() {
        isLoading = true;
      });
      loadRecipes();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(child: Text(errorMessage!, textAlign: TextAlign.center));
    }

    if (products.isEmpty) {
      return const Center(child: Text("No recipes found"));
    }

    final categories = ["All Recipes", "Breakfast", "Lunch", "Dinner"];
    final items = products[categories[widget.selectedIndex]] ?? [];

    return ProductsView(products: items);
  }
}
