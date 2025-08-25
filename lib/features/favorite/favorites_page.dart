import 'package:flutter/material.dart';
import 'package:recipies/features/favorite/favorites_view.dart';
import 'package:recipies/core/constant.dart';
import 'package:recipies/core/custom_search.dart';
import 'package:recipies/core/custom_drawer.dart';
import 'package:recipies/features/favorite/place_holder_page.dart';
import 'package:recipies/core/custom_bottom_nav_bar.dart';
import 'package:recipies/features/home/home_page.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu, color: kMainColor),
          onPressed: () {
            scaffoldKey.currentState?.openDrawer();
          },
        ),
        title: const Center(
          child: Text('Favorites', style: TextStyle(color: kMainColor)),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: kMainColor),
            onPressed: () {
              showSearch(context: context, delegate: CustomSearchDelegate());
            },
          ),
        ],
      ),
      drawer: CustomeDrawer(),
      body: const FavoritesView(),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 1, // Favorite is selected
        onTap: (index) {
          if (index == 0) {
            // Home
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          } else if (index > 1) {
            // Cart, Informations, Profile
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PlaceholderPage()),
            );
          }
        },
      ),
    );
  }
}
