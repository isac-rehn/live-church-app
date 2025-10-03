import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/login_screen.dart';
import 'package:live_curch_app/verification_code_screen.dart';
import 'package:live_curch_app/view/widgets/customField.dart';
import 'package:live_curch_app/view/widgets/custom_button.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  // AuthController authController = Get.find();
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
          padding: EdgeInsets.symmetric(vertical: mediaQuerySize.height * 0.01, horizontal: mediaQuerySize.width * 0.08),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(
                  height: mediaQuerySize.height * 0.06,
                ),
                Center(
                    child: Text(
                  'Forgot Password',
                  style: AppTextstyles.simpleTextMedium().copyWith(color: AppColors.buttonColor, fontSize: 24, fontWeight: FontWeight.w500),
                )),
                SizedBox(
                  height: mediaQuerySize.height * 0.01,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.1),
                  child: Text(textAlign: TextAlign.center, 'Enter your Email Address to receive a password reset link.', style: AppTextstyles.simpleText().copyWith(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.blackColor)),
                ),
                SizedBox(
                  height: mediaQuerySize.height * 0.03,
                ),
                CustomField(
                  controller: emailController,
                  text: 'Email',
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'please enter your email';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: mediaQuerySize.height * 0.03,
                ),
                Row(
                  children: [
                    Expanded(
                        child: CustomButton(
                      name: 'Continue',
                      onTap: () {
                        Get.to(() => VerificationCodeScreen());
                      },
                    )),
                  ],
                ),
                SizedBox(
                  height: mediaQuerySize.height * 0.03,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Remember Password? Back to',
                      style: AppTextstyles.simpleTextMedium().copyWith(color: AppColors.blackColor, fontSize: 14),
                    ),
                    TextButton(
                        onPressed: () {
                          Get.to(() => LoginScreen());
                        },
                        child: Text(
                          'Log in',
                          style: AppTextstyles.simpleTextMedium().copyWith(color: AppColors.blackColor, fontWeight: FontWeight.bold),
                        ))
                  ],
                ),
              ],
            ),
          ),
        ),
      )),
    );
  }
}
