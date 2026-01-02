import 'package:flutter/material.dart';

class DealcontainerView extends StatelessWidget {
  DealcontainerView({super.key});
  final Duration duration = Duration();

  String formatTimeDuration() {
    final int hour = DateTime.now().hour;
    final minutes = DateTime.now().minute;
    final seconds = DateTime.now().second;

    return '${hour}h ${minutes}m ${seconds}s remaining';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      height: 66,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0XFF4392F9),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        //crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 1,),
                Text(
                  'Deal of the Day',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color(0XFFFFFFFF),
                  ),
                ),
                SizedBox(height: 8.0),
                InkWell(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.alarm, color: Color(0XFFFFFFFF), size: 20),
                      SizedBox(width: 4.0),
                      Text(
                        formatTimeDuration(),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0XFFFFFFFF),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Container(
                height: 28,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.0),
                  border: Border.all(
                    color: Color(0XFFFFFFFF)
                  )
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        ' Vew all',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: Color(0XFFFFFFFF),
                        ),
                      ),
                      SizedBox(width: 6.0),
                      Icon(
                        Icons.arrow_forward,
                        size: 16.0,
                        color: Color(0XFFFFFFFF),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            onTap: () => print('View all from deal container view'),
          ),
        ],
      ),
    );
  }
}
