import 'package:flutter/material.dart';

class SummerSaleView extends StatelessWidget {
  const SummerSaleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 271,
      width: double.infinity,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(.circular(8)),
        color: Color(0XFFFFFFFF),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8)
              )
            ),
            clipBehavior: Clip.hardEdge,
            child: Image.asset(
              'assets/summer_sale/summer_sale.png',
              height: 204,
              fit: BoxFit.cover,
            ),
          ),

          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'New Arrivals',
                      style:
                          TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Summer’ 25 Collections',
                      style:
                          TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                    ),
                  ],
                ),

                /// BUTTON
                InkWell(
                  borderRadius: BorderRadius.circular(4),
                  onTap: () {},
                  child: Container(
                    height: 28,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: const Color(0XFFF83758),
                    ),
                    child: Row(
                      children: const [
                        Text(
                          'View all',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                              color: Colors.white),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward,
                            size: 16, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
