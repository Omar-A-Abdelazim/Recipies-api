import 'package:flutter/material.dart';
import 'package:recipies/core/constant.dart';

class IngredientsSection extends StatelessWidget {
  final List<String> ingredients;

  const IngredientsSection({super.key, required this.ingredients});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Ingredients',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.brown[200]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('View Ingredients'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: ingredients.length,
            itemBuilder: (context, index) {
              return Row(
                children: [
                  CircleAvatar(radius: 5, backgroundColor: kMainColor),
                  const SizedBox(width: 8),
                  Expanded(child: Text(ingredients[index])),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
