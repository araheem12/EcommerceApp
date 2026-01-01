
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBarMenuViewView extends StatelessWidget {
  const AppBarMenuViewView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              //print('From c1');
            },
            child: SvgPicture.asset(
              'assets/first_row/c1.svg',
              width: 24,
              height: 24,
            ),
          ),
          SizedBox(width: 83.5,),
           GestureDetector(
            onTap: () {
              //print('From c2');
            },
            child: SvgPicture.asset(
              'assets/first_row/c2.svg',
              width: 24,
              height: 24,
            ),
          ),
           SizedBox(width: 83.5,),
           GestureDetector(
            onTap: () {
              //print('From c3');
            },
            child: Image(image: AssetImage('assets/first_row/c3.png'),
              
            ),
          ),
        ],
        ),
    );
  }
}