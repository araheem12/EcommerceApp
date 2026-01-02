import 'package:flutter/material.dart';

class PromoBannerView extends StatelessWidget {
  const PromoBannerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      //padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          /// LEFT IMAGE + DECORATION
          SizedBox(
            height: 150,
            width: 130,
            child: Stack(
              children: [
                //Positioned(child: child),
                
                Padding(
                  padding: const EdgeInsets.fromLTRB(2.0, 0.0, 0.0, 0.0),
                  child: Image.asset('assets/banner/sprinkles.png'),
                ),
                Positioned(
                  top: 0,
                  bottom: 25,
                  left: 30,
                  right: 10,
                  child: Image.asset(
                    'assets/banner/promo_shoes.png',
                    height: 110,
                    width: 135,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          /// RIGHT CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '    Flat and Heels',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Stand a chance to get rewarded',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.fromLTRB(62.0, 4.0, 0.0, 4.0),
                  child: SizedBox(
                    // Wrap with SizedBox to force specific dimensions
                    width: 92,
                    height: 24,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF4665),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        // Reduce internal padding to fit content within the SizedBox
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 0,
                        ),
                        // Important: Set minimum size constraints explicitly
                        minimumSize: const Size(92, 24),
                      ),
                      onPressed: () {},
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Visit now',
                            style: TextStyle(fontSize: 12, color: Colors.white),
                          ),
                          SizedBox(width: 4), // Adjust spacing
                          Icon(
                            Icons.arrow_forward,
                            size: 12,
                            color: Colors.white,
                          ), // Adjust icon size
                        ],
                      ),
                    ),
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
