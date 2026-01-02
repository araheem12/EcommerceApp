import 'package:ecommerceapp/controllers/normal_sales_item_controller.dart';
import 'package:flutter/material.dart';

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
    return Container(
      height: 220,
      decoration: BoxDecoration(
        
      ),
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: normalSalesItemController.normalSaleItems.length,
            itemBuilder: (context, index) {
              return Container(
                height: 250,
                width: 142,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Color(0XFFFFFFFF),
                  borderRadius: BorderRadius.circular(4.0),
                ),
                margin: const EdgeInsets.only(right: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: .all(.circular(4)),
                      child: Image.asset(
                        normalSalesItemController
                            .normalSaleItems[index]
                            .imageData,
                        height: 100,
                        width: 144.76,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4.0, 0.0, 4.0, 0.0),
                      child: Text(
                        normalSalesItemController.normalSaleItems[index].heading,
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    SizedBox(height: 4,),
                    Padding(
                      padding: EdgeInsets.fromLTRB(4.0, 0.0, 0.0, 0.0),
                      child: Text(
                        normalSalesItemController
                            .normalSaleItems[index]
                            .cuttOffPrice,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4.0, 0.0, 0.0, 0.0),
                      child: Row(
                        children: [
                          Text(
                            normalSalesItemController
                                .normalSaleItems[index]
                                .realPrice,
                            style: const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: Color(0XFFBBBBBB),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            normalSalesItemController.normalSaleItems[index].sale,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0XFFFE735C),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(children: [const SizedBox(width: 4)]),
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
