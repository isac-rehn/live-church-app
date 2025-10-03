import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/getxControllers/dropdown_controller.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/view/screens/liturgy_screen.dart';

import '../widgets/custom_button.dart';

class ThirdScreen extends StatelessWidget {
  ThirdScreen({super.key});

  DropdownController dropdownController = Get.put(DropdownController());
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFD6AF43),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Language Selector
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white.withOpacity(0.2),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text('🇬🇷', style: TextStyle(fontSize: 18)),
                        SizedBox(width: 6),
                        Text('ΕΛ',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Logo and Title
                Center(child: Image.asset('assets/images/logos.png')),
                const SizedBox(height: 5),

                // Listen Button
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => LiturgyScreen()));
                  },
                  child: Center(
                      child: Image.asset(
                    dropdownController.isEnglish.value
                        ? 'assets/images/cirle_image.png'
                        : "assets/images/circle_image_ea.png",
                    scale: 1.2,
                  )),
                ),
                const SizedBox(height: 20),
                Text(
                  dropdownController.isEnglish.value
                      ? 'Today: Sunday, July 21 - St. Mary Magdalene'
                      : "Σήμερα: Κυριακή 21 Ιουλίου – Αγία Μαρία Μαγδαληνή",
                  style: AppTextstyles.simpleText()
                      .copyWith(color: AppColors.buttonColor),
                ),
                const SizedBox(height: 20),

                // What is read today
                Text(
                    dropdownController.isEnglish.value
                        ? 'What is read today'
                        : "Τι διαβάζεται σήμερα",
                    style: AppTextstyles.simpleTextBold()
                        .copyWith(color: AppColors.buttonColor, fontSize: 15)),
                const SizedBox(height: 10),

                // Subscription Box
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.buttonColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          dropdownController.isEnglish.value == true
                              ? 'Get full access with a subscription'
                              : "Αποκτήστε πρόσβαση με συνδρομή",
                          style: AppTextstyles.simpleTextBold().copyWith(
                              color: AppColors.buttonColor, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text(
                        dropdownController.isEnglish.value == true
                            ? 'Unlock all features and content with a subscription.'
                            : "Αποκτήστε πρόσβαση με συνδρομή",
                        style: AppTextstyles.simpleText()
                            .copyWith(color: AppColors.buttonColor),
                      ),
                      const SizedBox(height: 10),
                      CustomButton(
                        name: 'Subscribe',
                        width: 100,
                        height: 40,
                        radius: 6,
                        color: AppColors.buttonColor,
                        textStyle: AppTextstyles.simpleText().copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.secondaryColor),
                        onTap: () {},
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
