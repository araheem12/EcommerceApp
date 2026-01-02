import 'package:ecommerceapp/controllers/sales_collection_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';

class SaleitemView extends StatefulWidget {
  const SaleitemView({super.key});

  @override
  State<SaleitemView> createState() => _SaleitemViewState();
}

class _SaleitemViewState extends State<SaleitemView> {
  final SalesCollectionController salesCollectionController =
      SalesCollectionController();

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
      height: 40,
      width: 40,
      decoration: BoxDecoration(

        color: Color(0XFFBBBBBB), // fully transparent
         // full oval
         shape: BoxShape.circle,
        border: Border.all(
          
          color: Colors.black.withOpacity(0.15), // subtle outline
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.black, // visible icon
        ),
      ),
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 265,
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: salesCollectionController.saleItems.length,
            itemBuilder: (context, index) {
              return Container(
                
                width: 142,
                margin: const EdgeInsets.only(right: 12),
                padding: EdgeInsets.symmetric(vertical: 10,horizontal: 4),
                
                decoration: BoxDecoration(
                  color: Color(0XFFFFFFFF),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      
                        clipBehavior: Clip.antiAlias,
                         decoration: BoxDecoration(
                          color: Color(0XFFFFFFFF),
                  borderRadius: BorderRadius.circular(4)
                ),
                      child: Image.asset(
                        salesCollectionController.saleItems[index].imageData,
                        height: 124,
                        width: 170,
                        fit: .cover,
                      ),
                    ),
                    SizedBox(height: 8,),
                    Text(
                      salesCollectionController.saleItems[index].heading,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 12),
                    ),
                    SizedBox(height: 4,),
                    Text(
                      salesCollectionController.saleItems[index].title,
                      style: const TextStyle(fontSize: 10),
                      maxLines: 3,
                    ),
                    SizedBox(height: 4.0,),
                    Text(
                      salesCollectionController
                          .saleItems[index].cuttOffPrice,
                      style: const TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 12),
                    ),
                    Row(
                      children: [
                        Text(
                          salesCollectionController
                              .saleItems[index].realPrice,
                          style: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Color(0XFFBBBBBB),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          salesCollectionController.saleItems[index].sale,
                          style: const TextStyle(
                              fontSize: 10, color: Color(0XFFFE735C)),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        StarRating(
                          rating: 3.5,
                          size: 10,
                          color: const Color(0XFFEDB310),
                        ),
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
