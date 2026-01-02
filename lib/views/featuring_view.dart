import 'package:flutter/material.dart';

class FeaturingView extends StatelessWidget {
  const FeaturingView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      width: double.infinity,
      child: Row(
        // Use mainAxisAlignment to distribute space
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '  All Featured',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              height: 22/18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Montserrat',
              color: Color(0XFF000000),
            ),
          ),
          SizedBox(width: 32.0),
             Container(
            padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),

            decoration: BoxDecoration(
              color: Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(6.0),
              boxShadow: [
                BoxShadow(
                  offset: Offset(1, 1),
                  blurRadius: 16.0,
                  spreadRadius: 0.0,
                  color: Colors.black.withValues(alpha: 0.08),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                
                Text('Sort', style: TextStyle(color: Color(0XFF000000))),
                SizedBox(width: 2.0),
                Icon(Icons.swap_vert,color: Color(0XFF232327),)
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),

            decoration: BoxDecoration(
              color: Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(6.0),
              boxShadow: [
                BoxShadow(
                  offset: Offset(1, 1),
                  blurRadius: 16.0,
                  spreadRadius: 0.0,
                  color: Colors.black.withValues(alpha: 0.08),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                
                Text('Filter', style: TextStyle(color: Color(0XFF000000))),
                SizedBox(width: 2.0),
                ImageIcon(
                  AssetImage('assets/sort/Vector.png'),
                  color: Color(0XFF232327),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
