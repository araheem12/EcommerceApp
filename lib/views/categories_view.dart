
import 'package:ecommerceapp/controllers/categories_controller.dart';
import 'package:ecommerceapp/utils/fonts.dart';
import 'package:flutter/material.dart';
class CategoriesView extends StatelessWidget {
  const CategoriesView({
    super.key,
    required this.categoriesController,
  });

  final CategoriesController categoriesController;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 89,
      //width: double.infinity,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color(0XFFFFFFFF)
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        //physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: categoriesController.categories.length,
        itemBuilder: (context, index) {
          final category = categoriesController.categories[index];
          return Container(
            height: 56,
            width: 56,
            margin: EdgeInsets.only(right: 12),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Image.asset(
                    category.iconData,
                    height: 56,
                    width: 56,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  category.nameTag,
                  style: categoriesNameTagStyle,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
