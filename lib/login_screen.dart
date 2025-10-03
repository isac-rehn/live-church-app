import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/getxControllers/password_controller.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/forgot_password_screen.dart';
import 'package:live_curch_app/signup_screen.dart';
import 'package:live_curch_app/view/screens/bottom_nav_bar.dart';
import 'package:live_curch_app/view/screens/tutorial_screen_1.dart';
import 'package:live_curch_app/view/widgets/customField.dart';
import 'package:live_curch_app/view/widgets/custom_button.dart';
import 'package:live_curch_app/view/widgets/social_mediaicon_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

GlobalKey<FormState> formKey = GlobalKey();
PasswordController passwordControllers = Get.put(PasswordController());
// AuthController authController = Get.find();

TextEditingController emailcontroller = TextEditingController();
TextEditingController passwordController = TextEditingController();

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        height: mediaQuerySize.height,
        width: mediaQuerySize.width,
        color: Color(0xffD4AC2B),
        child: SingleChildScrollView(
          child: SafeArea(
              child: Form(
            key: formKey,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.08, vertical: 0),
              child: Column(
                children: [
                  SizedBox(
                    height: mediaQuerySize.height * 0.08,
                  ),
                  Center(
                      child: Text(
                    'Welcome Back',
                    style: AppTextstyles.simpleTextMedium().copyWith(color: AppColors.buttonColor, fontSize: 24, fontWeight: FontWeight.w500),
                  )),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03,
                  ),
                  SizedBox(),
                  CustomField(
                    controller: emailcontroller,
                    text: 'Email',
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.02,
                  ),
                  CustomField(
                    controller: passwordController,
                    text: 'Password',
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter your password';
                      }
                      return null;
                    },
                    isSuffixIcon: true,
                    suffixIcon: Obx(
                      () => IconButton(
                        icon: Icon(
                          passwordControllers.isPasswordVisible.value ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: passwordControllers.togglePasswordVisibility,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.circle_outlined,
                          ),
                          SizedBox(
                            width: mediaQuerySize.width * 0.012,
                          ),
                          Text('Remember Password', style: AppTextstyles.simpleText().copyWith(color: Colors.black.withOpacity(0.56), fontSize: 12)),
                        ],
                      ),
                      TextButton(
                          onPressed: () {
                            Get.to(() => ForgotPasswordScreen());
                          },
                          child: Text('Forget Password?', style: AppTextstyles.simpleText().copyWith(color: AppColors.buttonColor, fontSize: 14))),
                    ],
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: CustomButton(
                        // isLoading: authController.loginLoading.value,
                        name: 'Sign in',
                        onTap: () {
                          Get.to(() => TotorialScreen1());
                          // if (formKey.currentState!.validate()) {
                          //   authController.loginController(email: emailcontroller.text, password: passwordController.text).then(
                          //     (value) {
                          //       if (value == true) {
                          //         Get.to(() => BottomNavigationBarScreen());
                          //       }
                          //     },
                          //   );
                          // }
                          print('no');
                        },
                      )),
                    ],
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: Color(0xffE9E9E9),
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          'Or With',
                          style: TextStyle(
                            color: AppColors.blackColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: AppColors.whiteColor,
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.02,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.01),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SocialMediaIconsRow(
                          imgUrl: 'assets/images/google.png',
                        ),
                        SizedBox(
                          width: mediaQuerySize.width * 0.02,
                        ),
                        SocialMediaIconsRow(
                          imgUrl: 'assets/images/facebook.png',
                        ),
                        SizedBox(
                          width: mediaQuerySize.width * 0.02,
                        ),
                        SocialMediaIconsRow(
                          imgUrl: 'assets/images/apple.png',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.015,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'If you dont have account',
                        style: AppTextstyles.simpleTextMedium().copyWith(color: AppColors.blackColor, fontSize: 14),
                      ),
                      TextButton(
                          onPressed: () {
                            Get.to(() => SignupScreen());
                          },
                          child: Text(
                            'Sign Up',
                            style: AppTextstyles.simpleTextMedium().copyWith(color: AppColors.blackColor, fontWeight: FontWeight.bold),
                          ))
                    ],
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03,
                  ),
                ],
              ),
            ),
          )),
        ),
      ),
    );
  }
}
