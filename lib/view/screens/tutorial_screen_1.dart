import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/view/screens/bottom_nav_bar.dart';

import '../widgets/custom_button.dart';

class TotorialScreen1 extends StatelessWidget {
  TotorialScreen1({super.key});

  RxInt selectedIndex = 0.obs;
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor:
          Color(0xFFD4AF37), // Approximated background color from image
      body: SafeArea(
        child: Column(
          children: [
            Spacer(flex: 2),
            // Candle Image
            Center(
              child: Image.asset(
                'assets/images/image 1 (1).png', // Make sure to add your candle image here
                height: size.height * 0.3,
              ),
            ),
            const SizedBox(height: 10),
            // Page Indicator (center dots)
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: selectedIndex.value == index ? 10 : 6,
                    height: selectedIndex.value == index ? 10 : 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selectedIndex.value == index
                          ? Colors.black
                          : Colors.black26,
                    ),
                  );
                }),
              );
            }),
            const SizedBox(height: 20),
            // Title
            Obx(() {
              return Text(
                  selectedIndex.value == 0
                      ? "Listen to the\nSunday Liturgy"
                      : selectedIndex.value == 1
                          ? "Greek & English Translation"
                          : "Access Daily Readings",
                  textAlign: TextAlign.center,
                  style: AppTextstyles.simpleTextBold().copyWith(
                    color: Colors.black,
                    fontSize: 22,
                  ));
            }),
            const SizedBox(height: 10),
            // Subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Obx(() {
                return Text(
                  selectedIndex.value == 0
                      ? "Tap ${"Listen to the Liturgy"} on Sundays for live/recorded streaming."
                      : selectedIndex.value == 1
                          ? "Tap the 🇬🇷 / 🇬🇧 icon at the top-right corner to switch languages anytime.  Listen, read, and explore the Liturgy in the language you understand best."
                          : "Discover the daily Apostle, Gospel, and hymns under “What is read today.”  Subscribe to unlock full readings and exclusive spiritual content.",
                  textAlign: TextAlign.center,
                  style: AppTextstyles.simpleTextMedium().copyWith(
                    color: Colors.black87,
                    fontSize: 14,
                  ),
                );
              }),
            ),
            Spacer(flex: 3),
            // Buttons

            Obx(() {
              return SizedBox(
                  child: selectedIndex.value < 2
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // SKIP
                              GestureDetector(
                                onTap: () {
                                  if (selectedIndex.value < 2) {
                                    selectedIndex.value =
                                        selectedIndex.value + 1;
                                  }
                                },
                                child: Text(
                                  'SKIP',
                                  style:
                                      AppTextstyles.simpleTextMedium().copyWith(
                                    color: AppColors.buttonColor,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              // NEXT

                              CustomButton(
                                onTap: () {
                                  if (selectedIndex.value < 2) {
                                    selectedIndex.value =
                                        selectedIndex.value + 1;
                                  }
                                },
                                name: 'NEXT',
                                width: size.width * 0.25,
                                height: 45,
                                radius: 35,
                                textStyle: AppTextstyles.simpleTextBold()
                                    .copyWith(
                                        color: AppColors.secondaryColor,
                                        fontSize: 16),
                              )
                            ],
                          ),
                        )
                      : CustomButton(
                          textStyle: AppTextstyles.simpleTextBold().copyWith(
                              color: AppColors.secondaryColor, fontSize: 16),
                          radius: 30,
                          name: 'Start',
                          width: size.width * 0.7,
                          onTap: () {
                            Get.to(() => BottomNavBarScreen());
                          }));
            }),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
