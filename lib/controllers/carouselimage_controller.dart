import 'package:ecommerceapp/models/carousel_image.dart';
import 'package:get/get.dart';

class CarouselImageController extends GetxController{
  var carouselImages = <CarouselImage>[
    CarouselImage(imagePath: 'assets/carousel/carousel.jpg', heading: '50-40% OFF', title: 'Now in (product)', subtitle: 'All colours', buttonText: ' Shop Now'),
    CarouselImage(imagePath: 'assets/carousel/carousel.jpg', heading: '50-40% OFF', title: 'Now in (product)', subtitle: 'All colours', buttonText: ' Shop Now'),
    CarouselImage(imagePath: 'assets/carousel/carousel.jpg', heading: '50-40% OFF', title: 'Now in (product)', subtitle: 'All colours', buttonText: ' Shop Now'),
  ];
}