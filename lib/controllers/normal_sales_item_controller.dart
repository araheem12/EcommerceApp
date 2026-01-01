import 'package:ecommerceapp/models/normalsaleitem.dart';
import 'package:get/state_manager.dart';

class NormalSalesItemController extends GetxController {
  var normalSaleItems = <NormalSaleItem>[
    NormalSaleItem(imageData: 'assets/normal_saleitem/nsi1.png', heading: 'IWC Schaffhausen 2021 Pilots Watch "SIHH 2019" 44mm', cuttOffPrice: '₹650', realPrice: '₹1599', sale: '60%Off'),
    NormalSaleItem(imageData: 'assets/normal_saleitem/nsi2.png', heading: 'Labbin White Sneakers For Men and Female', cuttOffPrice: '₹650', realPrice: '₹1250', sale: '70%Off'),
    NormalSaleItem(imageData: 'assets/normal_saleitem/nsi3.png', heading: 'Mammon Womens Handbag(Set of 3, Beige)', cuttOffPrice: '₹750', realPrice: '₹1999', sale: '60%Off'),
    NormalSaleItem(imageData: 'assets/normal_saleitem/nsi4.png', heading: 'Do Bhai Women Wedges Sandal (Butterfly)', cuttOffPrice: '₹750', realPrice: '₹1499', sale: '50%Off'),
    NormalSaleItem(imageData: 'assets/normal_saleitem/nsi5.png', heading: 'Lakme Enrich Matte Lipstick - Shade RM1(4.7gm)', cuttOffPrice: '₹950', realPrice: '₹1990', sale: '60%Off'),
  ];
}