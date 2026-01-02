import 'package:ecommerceapp/controllers/carouselimage_controller.dart';
import 'package:ecommerceapp/controllers/categories_controller.dart';
import 'package:ecommerceapp/views/normalsaleitem_view.dart';
import 'package:ecommerceapp/views/promobanner_view.dart';
import 'package:ecommerceapp/views/saleitem_view.dart';
import 'package:ecommerceapp/views/saleitems_view.dart';
import 'package:ecommerceapp/views/specialoffers_view.dart';
import 'package:ecommerceapp/views/summersale_view.dart';
import 'package:ecommerceapp/views/trendingproducts_view.dart';
import 'package:ecommerceapp/views/appbar_view.dart';
import 'package:ecommerceapp/views/carouselimage_view.dart';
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
  final CarouselImageController carouselImageController = CarouselImageController();
  List<String> heading = ['Sponsered','Sponsered','Sponsered','Sponsered'];
  List<String> sponserImages = [
    'assets/Sponsers/sp1.png',
    'assets/Sponsers/sp2.png',
    'assets/Sponsers/sp3.png',
    'assets/Sponsers/sp4.png'
    ];
  List<String> sale = ['Shop Now','up to 27% Off','up to 50% Off','From ₹25,990'];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 247, 245, 245),
      body: SafeArea(
        child: Padding(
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
                      CategoriesView(
                        categoriesController: categoriesController,
                      ),
                      SizedBox(height: 16),
                      CarouselIndicator(
                        carouselImageController: carouselImageController,
                      ),
                      SizedBox(height: 16),
                      DealcontainerView(),
                      SizedBox(height: 16),
                      SaleitemView(),
                      SizedBox(height: 16),
                      SpecialOffersView(),
                      SizedBox(height: 16),
                      PromoBannerView(),
                      SizedBox(height: 16),
                      TrendingproductsView(),
                       SizedBox(height: 16),
                       NormalSaleitemView(),
                        SizedBox(height: 16,),
                       SummerSaleView(),
                       SizedBox(height: 16,),
                       SaleItemView(sponserImages: sponserImages, heading: heading, sale: sale),
                       SizedBox(height: 21,),
                       //CustomNavBarScreen()
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
