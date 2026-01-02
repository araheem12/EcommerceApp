import 'package:ecommerceapp/utils/fonts.dart';
import 'package:flutter/widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerceapp/controllers/carouselimage_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CarouselIndicator extends StatefulWidget {
  const CarouselIndicator({super.key, required this.carouselImageController});
  final CarouselImageController carouselImageController;

  @override
  State<CarouselIndicator> createState() => _CarouselIndicatorState();
}

class _CarouselIndicatorState extends State<CarouselIndicator> {
  @override
  void initState() {
    super.initState();
  }

  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: widget.carouselImageController.carouselImages.length,
          itemBuilder:
              (BuildContext context, int itemIndex, int pageViewIndex) {
                return Container(
                  height: 189,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.0),
                    image: DecorationImage(
                      image: AssetImage(
                        widget
                            .carouselImageController
                            .carouselImages[itemIndex]
                            .imagePath,
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          widget
                              .carouselImageController
                              .carouselImages[itemIndex]
                              .heading,
                          style: carouelHeadingStyle,
                        ),
                        Text(
                          widget
                              .carouselImageController
                              .carouselImages[itemIndex]
                              .title,
                          style: carouselTitleStyle,
                        ),
                        Text(
                          widget
                              .carouselImageController
                              .carouselImages[itemIndex]
                              .subtitle,
                          style: carouselTitleStyle,
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 8.0),
                          height: 32,
                          width: 100,
                          decoration: BoxDecoration(
                            color: const Color(0XFFff8ea2),
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: Color(0XFFFFFFFF)
                              )
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Text(
                                    widget
                                        .carouselImageController
                                        .carouselImages[itemIndex]
                                        .buttonText,
                                    style: carouselButtonTextStyle,
                                  ),
                                ),
                                carouselButtonIconStyle,
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
          options: CarouselOptions(
            height: 200.0,
            autoPlay: true,
            enlargeCenterPage: true,
            aspectRatio: 16 / 9,
            autoPlayCurve: Curves.fastOutSlowIn,
            enableInfiniteScroll: true,
            onPageChanged: (index, reason) => setState(() {
              activeIndex = index;
            }),
            autoPlayAnimationDuration: Duration(milliseconds: 1300),
            viewportFraction: 1.0,
          ),
        ),
        SizedBox(height: 16.0),
        AnimatedSmoothIndicator(
          activeIndex: activeIndex,
          curve: Curves.easeInOut,
          count: widget.carouselImageController.carouselImages.length,
          effect: SlideEffect(
            dotHeight: 9.0,
            dotWidth: 9.0,
            activeDotColor: Color(0XFFff8ea2),
            dotColor: Color(0XFFD9D9D9),
            radius: 9.0,
            spacing: 4.0,
          ),
        ),
      ],
    );
  }
}
