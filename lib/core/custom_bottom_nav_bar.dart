import 'package:flutter/material.dart';
import 'package:recipies/core/constant.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home, color: kMainColor),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite, color: kMainColor),
          label: 'Favorite',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart, color: kMainColor),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.info, color: kMainColor),
          label: 'Informations',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person, color: kMainColor),
          label: 'Profile',
        ),
      ],
      onTap: onTap,
    );
  }
}
