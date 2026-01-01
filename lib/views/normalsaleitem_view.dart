import 'package:ecommerceapp/controllers/normal_sales_item_controller.dart';
import 'package:ecommerceapp/controllers/sales_collection_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';

class NormalSaleitemView extends StatefulWidget {
  const NormalSaleitemView({super.key});

  @override
  State<NormalSaleitemView> createState() => _SaleitemViewState();
}

class _SaleitemViewState extends State<NormalSaleitemView> {
  final NormalSalesItemController normalSalesItemController =
      NormalSalesItemController();

  final ScrollController _scrollController = ScrollController();

  void _scrollRight() {
    _scrollController.animateTo(
      _scrollController.offset + 160,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Widget _nextArrowButton() {
    return GestureDetector(
      onTap: _scrollRight,
      child: Container(
        height: 56,
        width: 32,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Center(
          child: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: normalSalesItemController.normalSaleItems.length,
            itemBuilder: (context, index) {
              return Container(
                width: 142,
                margin: const EdgeInsets.only(right: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      normalSalesItemController.normalSaleItems[index].imageData,
                      height: 124,
                      width: 170,
                      fit: BoxFit.cover,
                    ),
                    Text(
                     normalSalesItemController.normalSaleItems[index].heading,
                      style: const TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 12),
                    ),
                   
                    Text(
                     normalSalesItemController.normalSaleItems[index].cuttOffPrice,
                      style: const TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 12),
                    ),
                    Row(
                      children: [
                        Text(
                         normalSalesItemController.normalSaleItems[index].realPrice,
                          style: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Color(0XFFBBBBBB),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                         normalSalesItemController.normalSaleItems[index].sale,
                          style: const TextStyle(
                              fontSize: 10, color: Color(0XFFFE735C)),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        
                        const SizedBox(width: 4),
                        
                      ],
                    ),
                  ],
                ),
              );
            },
          ),

          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _nextArrowButton(),
          ),
        ],
      ),
    );
  }
}
