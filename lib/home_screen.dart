import 'package:ecommerceapp/controllers/carouselimage_controller.dart';
import 'package:ecommerceapp/controllers/categories_controller.dart';
import 'package:ecommerceapp/views/appbar_view.dart';
import 'package:ecommerceapp/views/carouselImage_view.dart';
import 'package:ecommerceapp/views/categories_view.dart';
import 'package:ecommerceapp/views/dealcontainer_view.dart';
import 'package:ecommerceapp/views/featuring_view.dart';
import 'package:ecommerceapp/views/searchbar_view.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CategoriesController categoriesController = CategoriesController();
  final CarouselImageController carouselImageController =
      CarouselImageController();
  final PageController controller = PageController();
  final Duration duration = Duration();

  String formatTimeDuration() {
    final int hour = DateTime.now().hour;
    final minutes = DateTime.now().minute;
    final seconds = DateTime.now().second;

    return '${hour}h ${minutes}m ${seconds}s remaining';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 247, 245, 245),
      appBar: AppBar(title: const Text('Home Screen'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              AppBarMenuViewView(),
              SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    SearchBarMenuView(),
                    SizedBox(height: 16),
                    FeaturingView(),
                    SizedBox(height: 16),
                    CategoriesView(categoriesController: categoriesController),
                    CarouselIndicator(
                      carouselImageController: carouselImageController,
                    ),
                    SizedBox(height: 16),
                    DealcontainerView(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}