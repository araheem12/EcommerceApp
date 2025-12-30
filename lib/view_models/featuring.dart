
import 'package:flutter/material.dart';

class Featuring extends StatelessWidget {
  const Featuring({
    super.key,
  });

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
              fontWeight: FontWeight.bold,
              fontFamily: 'Montserrat',
              color: Color(0XFF000000),
            ),
          ),
          SizedBox(width: 32.0),
          Container(
            decoration: BoxDecoration(
              boxShadow:[
                BoxShadow(
                  offset: Offset(1, 1 ),
                  blurRadius: 16.0,
                  spreadRadius: 0.0,     
                  color: Colors.black.withValues(alpha: 0.08  ),
                ),
              ]
            ),
            child: ElevatedButton(
              onPressed: () {
                print('sorting');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Color.fromARGB(255, 255, 255, 255),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                // Add some padding to control button size better
                padding: EdgeInsets.symmetric(horizontal: 8.0), 
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Sort', style: TextStyle(color: Color(0XFF000000))),
                  SizedBox(width: 2.0),
                  Icon(
                    size: 16,
                    Icons.swap_vert,
                    color: Color(0XFF000000),
                  ),
                ],
              ),
            ),
          ),
           Container(
            decoration: BoxDecoration(
              boxShadow:[
                BoxShadow(
                  offset: Offset(1, 1 ),
                  blurRadius: 16.0,
                  spreadRadius: 0.0,     
                  color: Colors.black.withValues(alpha: 0.08  ),
                ),
              ]
            ),
             child: ElevatedButton(
              onPressed: () {
                print('sorting');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Color.fromARGB(255, 255, 255, 255),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                // Add some padding to control button size better
                padding: EdgeInsets.symmetric(horizontal: 8.0), 
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Filter', style: TextStyle(color: Color(0XFF000000))),
                  SizedBox(width: 2.0),
                  ImageIcon(AssetImage('assets/sort/Vector.png'),color: Color(0XFF232327),)
                ],
              ),
                       ),
           ),
        ],
      ),
    );
  }
}
