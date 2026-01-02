import 'package:flutter/material.dart';

class TrendingproductsView extends StatelessWidget {
  TrendingproductsView({super.key});
  final Duration duration = Duration();

  String formatTimeDuration() {
    final day = DateTime.now().day;
    final month = DateTime.now().month;
    final year = DateTime.now().year;

    return 'Last Date $day/$month/$year ';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      height: 66,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0XFFFD6E87),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        //crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trending Products',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color(0XFFFFFFFF),
                  ),
                ),
                SizedBox(height: 6.0),
                InkWell(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.calendar_month, color: Color(0XFFFFFFFF), size: 20),
                      SizedBox(width: 4.0),
                      Text(
                        formatTimeDuration(),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0XFFFFFFFF),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 23,
            width: 79,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.0),
              border: Border.all(
                color: Color(0XFFFFFFFF),
                
              )
            ),
            child: InkWell(
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Vew All',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Color(0XFFFFFFFF),
                      ),
                    ),
                    SizedBox(width: 4.0),
                    Icon(
                      Icons.arrow_forward,
                      size: 16.0,
                      color: Color(0XFFFFFFFF),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
