import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/view/screens/onboarding_screen2.dart';
import 'package:live_curch_app/view/widgets/custom_button.dart';

class OnBoardingScreenOne extends StatelessWidget {
  const OnBoardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        height: mediaQuerySize.height,
        width: mediaQuerySize.width,
        color: Color(0xffD4AC2B),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/svgs/image 1.png'),
            SizedBox(
              height: 20,
            ),
            Text(
              '🕯 Welcome to the Orthodox App',
              style: AppTextstyles.simpleTextBold().copyWith(
                color: Colors.black,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                "Experience live and offline liturgy subtitles directly from your device, anytime and anywhere.",
                textAlign: TextAlign.center,
                style: AppTextstyles.simpleText().copyWith(color: Colors.black),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: CustomButton(
                name: 'Next',
                onTap: () {
                  Get.to(() => OnBoardingScreenTwo());
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
