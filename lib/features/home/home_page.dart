import 'package:recipies/core/constant.dart';
import 'package:recipies/core/custom_search.dart';
import 'package:recipies/core/custom_drawer.dart';
import 'package:recipies/core/product_slider.dart.dart';
import 'package:flutter/material.dart';
import 'package:recipies/features/favorite/place_holder_page.dart';
import 'package:recipies/features/home/category_section.dart';
import 'package:recipies/features/home/products_section.dart';
import 'package:recipies/features/favorite/favorites_page.dart';
import 'package:recipies/core/custom_bottom_nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  int selectedIndex = 0;
  final List<String> foodCategories = const [
    "All Recipes",
    "Breakfast",
    "Lunch",
    "Dinner",
  ];

  @override
  Widget build(BuildContext context) {
    SizeConstants().init(context);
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
          child: Text('Home', style: TextStyle(color: kMainColor)),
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
      body: Stack(
        children: [
          Positioned(
            left: 0,
            top: 10,
            right: 0,
            child: SizedBox(
              height: 250,
              width: double.infinity,
              child: ProductSlider(),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 300,
            child: CategorySection(
              categories: foodCategories,
              selectedIndex: selectedIndex,
              onCategorySelected: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),
          ),
          Positioned(
            top: 370,
            left: 0,
            right: 0,
            bottom: 0,
            child: ProductsSection(selectedIndex: selectedIndex),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            // Favorite
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const FavoritesPage()),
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
