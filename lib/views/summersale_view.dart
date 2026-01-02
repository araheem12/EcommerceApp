import 'package:flutter/material.dart';

class SummerSaleView extends StatelessWidget {
  const SummerSaleView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
     height: 265,
     width: double.infinity,
     decoration: BoxDecoration(
       color: Color(0XFFFFFF),
       borderRadius: BorderRadius.circular(8.0)
     ),
     child: 
     Column(
       children: [
         Image.asset('assets/summer_sale/summer_sale.png',height: 204,width: 343,),
         Row(
           children: [
             Column(
               mainAxisAlignment: MainAxisAlignment.start,
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
               Text('New Arivals',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 20),),
               SizedBox(height: 4,),
               Text('Summer’ 25 Collections',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 16),)
             ],
             ),
             Padding(
               padding: const EdgeInsetsGeometry.fromLTRB(29.0, 12.0, 0.0, 0.0),
               child: InkWell(
                 child: Container(
                   height: 28,
                   width: 89,
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(4.0),
                     color: Color(0XFFF83758)
                   ),
                   padding: EdgeInsets.fromLTRB(15.0, 0.0, 0.0, 2.0),
                   child: Row(
                     children: [
                       Text('View all',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12,color: Color(0XFFFFFFFF)),),
                       SizedBox(width: 2,),
                       Icon(Icons.arrow_forward,size: 16,color: Color(0XFFFFFFFF),)
                     ],
                   ),
                 ),
               ),
             )  
           ],
         )
       ],
     ),
    );
  }
}