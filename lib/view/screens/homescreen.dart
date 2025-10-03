import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/getxControllers/dropdown_controller.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/view/widgets/arrow_back_button.dart';
import 'package:live_curch_app/view/widgets/custom_button.dart';
import 'package:table_calendar/table_calendar.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  DropdownController dropdownController = Get.put(DropdownController());

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      // backgroundColor: const Color(0xffD4AC2B),
      appBar: AppBar(
        backgroundColor: const Color(0xffD4AC2B),
        title: Text(
            dropdownController.isEnglish.value 
                ? "View Liturgy"
                : "Ημερολόγιο",
            style:
                AppTextstyles.simpleTextBold().copyWith(color: Colors.black)),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          height: mediaQuerySize.height,
          width: mediaQuerySize.width,
          color: const Color(0xffD4AC2B),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Container(
                //   width: mediaQuerySize.width,
                //   padding: EdgeInsets.symmetric(horizontal: 16, vertical: 40),
                //   alignment: Alignment.centerLeft,
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text('Divine Liturgy',
                //           style: AppTextstyles.simpleTextBold().copyWith(
                //             color: Colors.black,
                //             fontSize: 14,
                //           )),
                //       SizedBox(height: 4),
                //       Text('Welcome, Sotiriosch',
                //           style: AppTextstyles.simpleTextBold().copyWith(
                //             color: Colors.black,
                //             fontSize: 28,
                //           )),
                //     ],
                //   ),
                // ),
                const SizedBox(height: 24),
                Container(
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20))),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 16),
                    child: Column(
                      children: [
                        // _buildCard(
                        //   context,
                        //   title: 'Divine Liturgy',
                        //   subtitle: 'Saturday, May 18',
                        //   tag: 'Feast of St. John the Martyr',
                        //   description: 'Today We Commemorate Pope John I Who Suffered For The Orthodox Faith In The 6th Century.',
                        //   buttonText: 'Join Now',
                        //   onTap: () {},
                        // ),
                        const SizedBox(height: 16),
                        const LiturgicalCalendarCard(),
                        const SizedBox(height: 16),
                        _buildCard(
                          context,
                          title: dropdownController.isEnglish.value
                              ? 'May 18, 2025'
                              : "Ιούνιος 15 – Κυριακή",
                          subtitle: dropdownController.isEnglish.value
                              ? 'All Saints Day, Fathers Day, Saint Augustine, Saint Monica, Saint Jerome'
                              : "Ημέρα των Αγίων Πάντων, Ημέρα του Πατέρα, Άγιος Αυγουστίνος, Αγία Μόνικα, Άγιος Ιερώνυμος",
                          buttonText: dropdownController.isEnglish.value
                              ? 'Listen to Liturgy'
                              : "Ακούστε Λειτουργία",
                          onTap: () {},
                          showTag: false,
                          showDescription: false,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context,
      {required String title,
      String? subtitle,
      String? tag,
      String? description,
      required String buttonText,
      required VoidCallback onTap,
      bool showTag = true,
      bool showDescription = true}) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Container(
      width: mediaQuerySize.width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 233, 230, 230),
                    borderRadius: BorderRadius.circular(8)),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.home,
                    size: 30,
                  ),
                )),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                if (subtitle != null)
                  Text(subtitle, style: const TextStyle(color: Colors.grey)),
                if (showTag && tag != null)
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: Colors.orange[100],
                        borderRadius: BorderRadius.circular(8)),
                    child: Text(tag,
                        style: const TextStyle(
                            color: Color(0xffD90606), fontSize: 12)),
                  ),
                if (showDescription && description != null)
                  Text(description,
                      style: const TextStyle(color: Colors.black54)),
                const SizedBox(height: 12),
                CustomButton(name: buttonText, onTap: onTap),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildCalendarCard(BuildContext context) {
  //   // Placeholder - replace with your actual calendar widget
  //   Size mediaQuerySize = MediaQuery.of(context).size;
  //   return Container(
  //     width: mediaQuerySize.width,
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       color: AppColors.whiteColor,
  //       borderRadius: BorderRadius.circular(16),
  //       boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: const [
  //         Text('Liturgical Calendar', style: TextStyle(fontWeight: FontWeight.bold)),
  //         SizedBox(height: 8),
  //         // Replace with real calendar widget
  //         Placeholder(fallbackHeight: 250),
  //       ],
  //     ),
  //   );
  // }
}

class LiturgicalCalendarCard extends StatefulWidget {
  const LiturgicalCalendarCard({super.key});

  @override
  State<LiturgicalCalendarCard> createState() => _LiturgicalCalendarCardState();
}

class _LiturgicalCalendarCardState extends State<LiturgicalCalendarCard> {
  DateTime _focusedDay = DateTime.utc(2025, 5, 18);
  DateTime? _selectedDay = DateTime.utc(2025, 5, 18);

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    DropdownController dropdownController = Get.put(DropdownController());

    return Container(
      width: mediaQuerySize.width,
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dropdownController.isEnglish.value
                    ? 'June 2025'
                    : "Ιούνιος 2025",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              // const SizedBox(height: 4),
              Icon(Icons.calendar_month)
              // Text(
              //   'May, 2025',
              //   style: TextStyle(color: Colors.grey[700]),
              // ),
            ],
          ),
          const SizedBox(height: 12),
          TableCalendar(
            firstDay: DateTime.utc(2024, 1, 1),
            lastDay: DateTime.utc(2026, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            calendarFormat: CalendarFormat.month,
            headerVisible: false,
            daysOfWeekHeight: 30,
            calendarStyle: CalendarStyle(
              selectedDecoration: const BoxDecoration(
                color: AppColors.secondaryColor,
                shape: BoxShape.circle,
              ),
              selectedTextStyle: const TextStyle(color: Colors.white),
              todayDecoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: Colors.grey),
                shape: BoxShape.rectangle,
              ),
              todayTextStyle: const TextStyle(color: Colors.black),
              weekendTextStyle: const TextStyle(color: Colors.black54),
              defaultTextStyle: const TextStyle(color: Colors.black),
              cellMargin: const EdgeInsets.all(4),
            ),
            daysOfWeekStyle: const DaysOfWeekStyle(
              weekdayStyle: TextStyle(fontWeight: FontWeight.bold),
              weekendStyle: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
