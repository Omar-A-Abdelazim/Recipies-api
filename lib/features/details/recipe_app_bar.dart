import 'package:flutter/material.dart';

class RecipeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onFavoritePressed;
  final bool isFavorite;

  const RecipeAppBar({
    super.key,
    required this.onFavoritePressed,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : Colors.black,
          ),
          onPressed: onFavoritePressed,
        ),
        IconButton(
          icon: const Icon(Icons.videocam, color: Colors.black),
          onPressed: () {}, // مجرد شكل
        ),
        IconButton(
          icon: const Icon(Icons.shopping_cart, color: Colors.black),
          onPressed: () {}, // مجرد شكل
        ),
        IconButton(
          icon: const Icon(Icons.share, color: Colors.black),
          onPressed: () {}, // مجرد شكل
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
