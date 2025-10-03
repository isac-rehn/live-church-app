import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/view/widgets/custom_button.dart';

import 'login_screen.dart';

class SuccessfullyPasswordResetted extends StatelessWidget {
  bool isRegistrationScreen;
  SuccessfullyPasswordResetted({super.key, this.isRegistrationScreen = false});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
          child: Container(
        height: mediaQuerySize.height,
        width: mediaQuerySize.width,
        color: Color(0xffD4AC2B),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: mediaQuerySize.height * 0.015, horizontal: mediaQuerySize.width * 0.04),
          child: Column(
            children: [
              SizedBox(
                height: mediaQuerySize.height * 0.06,
              ),
              CircleAvatar(
                maxRadius: 30,
                backgroundColor: AppColors.buttonColor,
                child: Icon(
                  Icons.check,
                  size: 35,
                  color: AppColors.whiteColor,
                ),
              ),
              SizedBox(
                height: mediaQuerySize.height * 0.02,
              ),
              Center(child: Text(isRegistrationScreen ? "Registration Successful!" : 'Successfully', style: AppTextstyles.simpleTextMedium().copyWith(color: AppColors.buttonColor, fontSize: 24, fontWeight: FontWeight.w500))),
              SizedBox(
                height: mediaQuerySize.height * 0.02,
              ),
              Text(
                  textAlign: TextAlign.center,
                  isRegistrationScreen ? "Your account is approved. You will receive a notification once your profile is activated." : 'A password reset link has been sent to your email address. Please click the link to reset your password.',
                  style: AppTextstyles.simpleText().copyWith(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.blackColor)),
              SizedBox(
                height: mediaQuerySize.height * 0.03,
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      onTap: () {
                        Get.to(() => LoginScreen());
                      },
                      name: 'Continue',
                      width: mediaQuerySize.width * 0.9,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: mediaQuerySize.height * 0.03,
              ),
              isRegistrationScreen
                  ? TextButton(
                      onPressed: () {
                        Get.to(() => LoginScreen());
                      },
                      child: Text(
                        'Back to Login',
                        style: AppTextstyles.simpleTextMedium().copyWith(color: AppColors.buttonColor),
                      ))
                  : SizedBox()
            ],
          ),
        ),
      )),
    );
  }
}
