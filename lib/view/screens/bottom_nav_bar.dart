import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/view/screens/calender_screen.dart';
import 'package:live_curch_app/view/screens/first_screen.dart';
import 'package:live_curch_app/view/screens/homescreen.dart';
import 'package:live_curch_app/view/screens/library_sreen.dart';
import 'package:live_curch_app/view/screens/prayer_book_screen.dart';
import 'package:live_curch_app/view/screens/profile_screen.dart';
import 'package:live_curch_app/view/screens/second_screen.dart';
import 'package:live_curch_app/view/screens/third_screen.dart';

class BottomNavBarScreen extends StatelessWidget {
  RxInt selectedIndex = 0.obs;

  final List<Widget> pages = [
    ThirdScreen(),
    HomeScreen(),
    LibraryScreen(),
    PrayerBookScreen(),
    MyProfileScreen()
  ];

  final List<IconData> icons = [
    Icons.home,
    Icons.calendar_month,
    Icons.headphones,
    Icons.church,
    Icons.person,
  ];

  final List<String> labels = ['Home', 'Calendar', 'Archive', "PrayerBook",'Profile',];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() => pages[selectedIndex.value]),
      bottomNavigationBar: Obx(() => Container(
            padding: EdgeInsets.symmetric(vertical: size.height * 0.015),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(5, (index) {
                bool isActive = selectedIndex.value == index;
                return GestureDetector(
                  onTap: () => selectedIndex.value = index,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isActive)
                        Container(
                          width: size.width * 0.07,
                          height: 3,
                          color: AppColors.buttonColor,
                          margin: EdgeInsets.only(bottom: 6),
                        )
                      else
                        SizedBox(height: 9),
                      Icon(
                        icons[index],
                        color: isActive ? AppColors.buttonColor : Colors.grey,
                        size: size.width * 0.06,
                      ),
                      SizedBox(height: 4),
                      Text(
                        labels[index],
                        style: TextStyle(
                          fontSize: 12,
                          color: isActive ? AppColors.buttonColor : Colors.grey,
                          fontWeight:
                              isActive ? FontWeight.w600 : FontWeight.normal,
                        ),
                      )
                    ],
                  ),
                );
              }),
            ),
          )),
    );
  }
}
