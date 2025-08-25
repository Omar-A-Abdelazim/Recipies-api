import 'dart:async';
import 'constant.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ProductSlider extends StatefulWidget {
  const ProductSlider({super.key});

  @override
  State<ProductSlider> createState() => _ProductSliderState();
}

class _ProductSliderState extends State<ProductSlider> {
  PageController pageController = PageController();
  int currentPage = 0;
  late Timer timer;
  List<String> images = [
    "assets/recipie1.jpg",
    "assets/recipie2.jpg",
    "assets/recipie3.jpg",
    "assets/recipie4.jpg",
    "assets/recipie5.jpg",
  ];
  List<String> titles = [
    "Kariwari Chicken Curry",
    "Kariwari Beef Curry",
    "Kariwari Salmon Curry",
    "Kariwari Fish Curry",
    "Kariwari Bird Curry",
  ];
  List<String> min = ["35 Min", "25 Min", "15 Min", "45 Min", "50 Min"];

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(Duration(seconds: 3), (Timer timer) {
      if (currentPage < images.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }
      pageController.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  void dispose() {
    timer.cancel();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        PageView.builder(
          controller: pageController,
          scrollDirection: Axis.horizontal,
          itemCount: images.length,
          itemBuilder: (context, index) {
            return ProductImage(
              page: pageController,
              image: images[index],
              title: titles[index],
              min: min[index],
            );
          },
        ),
        Positioned(
          bottom: 16,
          child: SmoothPageIndicator(
            controller: pageController,
            count: images.length,
            effect: WormEffect(
              dotHeight: 8,
              dotWidth: 8,
              dotColor: Colors.white,
              activeDotColor: kMainColor,
            ),
          ),
        ),
      ],
    );
  }
}

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.image,
    required this.title,
    required this.min,
    required this.page,
  });
  final String image;
  final String title;
  final String min;
  final PageController page;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.5),
            BlendMode.darken,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Text(
              'Featured Recipies',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: const Color.fromARGB(223, 230, 230, 230),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Spacer(),
                Row(
                  children: [
                    Icon(
                      Icons.timer,
                      color: Color.fromARGB(223, 230, 230, 230),
                    ),
                    SizedBox(width: 5),
                    Text(
                      min,
                      style: TextStyle(
                        color: const Color.fromARGB(255, 230, 230, 230),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
