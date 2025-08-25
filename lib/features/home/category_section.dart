import 'package:flutter/material.dart';
import 'package:recipies/features/home/categories_list_view_body.dart';

class CategorySection extends StatelessWidget {
  final List<String> categories;
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;

  const CategorySection({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: CatigoriesListView(
        categories: categories,
        selectedIndex: selectedIndex,
        onCategorySelected: onCategorySelected,
      ),
    );
  }
}
