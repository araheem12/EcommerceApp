import 'package:ecommerceapp/models/categories_model.dart';
import 'package:get/get.dart';

class CategoriesController extends GetxController {
  var categories = <CategoriesModel>[
    CategoriesModel(iconData: 'assets/collections/beauty.jpg', nameTag: 'Beauty'),
      CategoriesModel(iconData: 'assets/collections/fashion.jpg', nameTag: 'Fashion'),
      CategoriesModel(iconData: 'assets/collections/kids.jpg', nameTag: 'Kids'),
      CategoriesModel(iconData: 'assets/collections/mens.jpg', nameTag: 'Mens'),
      CategoriesModel(iconData: 'assets/collections/womens.jpg', nameTag: 'Womens'),
      CategoriesModel(iconData: 'assets/collections/gifts.jpg', nameTag: 'Gifts'),
  ];
  

}