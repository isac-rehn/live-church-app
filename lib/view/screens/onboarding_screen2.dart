import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/signup_screen.dart';
import 'package:live_curch_app/view/widgets/custom_button.dart';

class OnBoardingScreenTwo extends StatelessWidget {
  const OnBoardingScreenTwo({super.key});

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
              '🔓 Free Access vs ✨ Premium Access',
              style: AppTextstyles.simpleTextBold().copyWith(
                color: Colors.black,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                "• Enjoy Sunday-only liturgies each week at no cost.",
                textAlign: TextAlign.start,
                style: AppTextstyles.simpleText().copyWith(color: Colors.black),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                "• Unlock all weekly liturgies, feast day content, and full audio for just €2.99/month.",
                textAlign: TextAlign.start,
                style: AppTextstyles.simpleText().copyWith(color: Colors.black),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: CustomButton(
                name: 'Continue',
                onTap: () {
                  Get.to(() => SignupScreen());
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
