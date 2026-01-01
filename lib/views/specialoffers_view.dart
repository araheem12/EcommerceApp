
import 'package:flutter/material.dart';

class SpecialOffersView extends StatelessWidget {
  const SpecialOffersView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      width: 343,
      decoration: BoxDecoration(color: Color(0XFFFFFFFF)),
      child: Row(
        children: [
          Image.asset(
            'assets/speacial offer/speacialoffer.png',
            height: 60,
            width: 75,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              24.0,
              0.0,
              0.0,
              0.0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
    
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    0.0,
                    8.0,
                    32.0,
                    7.0,
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Special Offers',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(width: 8),
                      Image.asset(
                        'assets/speacial offer/😱.png',
                      ),
                    ],
                  ),
                ),
    
                Text(
                  'We make sure you get the\n offer you need at best prices',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    color: Colors.black,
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
