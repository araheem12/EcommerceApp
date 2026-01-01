import 'package:ecommerceapp/models/sales_collection.dart';
import 'package:get/state_manager.dart';

class SalesCollectionController extends GetxController {
  var saleItems = <SalesCollection>[
    SalesCollection(imageData: 'assets/sales_collection/S1.png', heading: 'Woman Printed Kurta', title: 'Neque porro quisquam est qui dolorem ipsum quia', cuttOffPrice: '₹1500', realPrice: '₹2499', sale: '40%Off', noOfReviews: 56890),
    SalesCollection(imageData: 'assets/sales_collection/S2.png', heading: 'HRX by Hritik Roshan', title: 'Neque porro quisquam est qui dolorem ipsum quia', cuttOffPrice: '₹2499', realPrice: '₹4999', sale: '50%Off', noOfReviews: 344567),
    SalesCollection(imageData: 'assets/sales_collection/S3.png', heading: 'Philips BHH880/10', title: 'Hair Straightening Brush With Keratin Infused Bristles (Black).', cuttOffPrice: '₹999', realPrice: '₹1999', sale: '50%Off', noOfReviews: 646776),
    SalesCollection(imageData: 'assets/sales_collection/S4.png', heading: 'TITAN Men Watch- 1806N.', title: 'This Titan watch in Black color is I wanted to buy for a long time', cuttOffPrice: '₹1500', realPrice: '₹3500', sale: '60%Off', noOfReviews: 15007),
  ];
}