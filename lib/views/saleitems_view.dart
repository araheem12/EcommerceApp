
import 'package:flutter/material.dart';

class SaleItemView extends StatelessWidget {
  const SaleItemView({
    super.key,
    required this.sponserImages,
    required this.heading,
    required this.sale,
  });

  final List<String> sponserImages;
  final List<String> heading;
  final List<String> sale;

  @override
  Widget build(BuildContext context) {
    return Container(
     height: 374,
     width: 337,
     decoration: BoxDecoration(
       color: Color(0XFFFFFFFF)
     ),
     child: Container(
       height: 365,
       width: 351,
        padding: const EdgeInsets.all(8.0),
        margin: const EdgeInsets.fromLTRB(0.0, 0.0, 8.0, 0.0),
       child: ListView.builder(
         itemCount: sponserImages.length,
         shrinkWrap: true,
         scrollDirection: Axis.horizontal,
         itemBuilder: (context,index){
         return Column(
           mainAxisAlignment: MainAxisAlignment.start,
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Text(heading[index],style: TextStyle(fontWeight: FontWeight.w500,fontSize: 20)),
             Image.asset(sponserImages[index],height: 300,width: 345,),
             Text(sale[index],style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16),)
             
           ],
         );
       }),
     ),
    );
  }
}
