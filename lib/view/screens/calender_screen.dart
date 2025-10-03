import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/View/widgets/custom_button.dart';
import 'package:live_curch_app/view/screens/liturgy_screen.dart';

class CalendarScreen extends StatelessWidget {
  final List<Map<String, String>> events = [
    {
      "date": "May 22, 2025",
      "title": "Feast Of Ascension",
    },
    {
      "date": "May 25, 2025",
      "title": "Sunday Of The Holy Fathers",
    },
    {
      "date": "June 1, 2025",
      "title": "Pentecost",
    },
  ];

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: Color(0xffD4AC2B),
        elevation: 0,
        title: Text("Calendar", style: AppTextstyles.simpleTextBold().copyWith(color: Colors.black)),
        centerTitle: true,
      ),
      body: Container(
        height: mediaQuerySize.height,
        color: Color(0xffD4AC2B),
        width: mediaQuerySize.width,
        child: Padding(
          padding: EdgeInsets.only(top: 8.0),
          child: Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                ),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListView.builder(
                  itemCount: events.length,
                  itemBuilder: (context, index) {
                    final event = events[index];
                    return Card(
                      color: Colors.white,
                      margin: EdgeInsets.only(bottom: mediaQuerySize.height * 0.02),
                      // padding: EdgeInsets.all(mediaQuerySize.width * 0.04),
                      // decoration: BoxDecoration(
                      //   color: AppColors.whiteColor,
                      //   borderRadius: BorderRadius.circular(12),
                      //   boxShadow: [
                      //     BoxShadow(
                      //       color: Colors.black.withOpacity(0.05),
                      //       blurRadius: 10,
                      //       spreadRadius: 2,
                      //     )
                      //   ],
                      // ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.calendar_today_outlined, size: 18, color: Colors.black54),
                                SizedBox(width: mediaQuerySize.width * 0.02),
                                Text(event['date']!, style: AppTextstyles.simpleTextMedium().copyWith(color: Colors.black87)),
                              ],
                            ),
                            SizedBox(height: mediaQuerySize.height * 0.01),
                            Text(event['title']!, style: AppTextstyles.simpleText().copyWith(color: Colors.black)),
                            SizedBox(height: mediaQuerySize.height * 0.02),
                            CustomButton(
                              name: "View Liturgy",
                              onTap: () {
                                Get.to(() => LiturgyScreen());
                              },
                              color: Colors.black,
                              textStyle: AppTextstyles.simpleTextMedium(),
                              height: mediaQuerySize.height * 0.06,
                              width: double.infinity,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
