import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/getxControllers/otp_verifi_cpntroller.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/Controller/utils/snackbar.dart';
import 'package:live_curch_app/successfully_reset_password.dart';
import 'package:live_curch_app/view/widgets/arrow_back_button.dart';
import 'package:live_curch_app/view/widgets/custom_button.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerificationCodeScreen extends StatefulWidget {
  String? email;
  VerificationCodeScreen({super.key, this.email});

  @override
  State<VerificationCodeScreen> createState() => _VerificationCodeScreenState();
}

class _VerificationCodeScreenState extends State<VerificationCodeScreen> {
  final VerificationController controller = Get.put(VerificationController());

  // AuthController authController = Get.find();

  TextEditingController pinCodeController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey();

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
            padding: EdgeInsets.symmetric(vertical: mediaQuerySize.height * 0.01, horizontal: mediaQuerySize.width * 0.06),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  SizedBox(height: mediaQuerySize.height * 0.1),
                  Center(
                    child: Text(
                      'Verification Code',
                      style: AppTextstyles.simpleTextMedium().copyWith(color: AppColors.buttonColor, fontSize: 24, fontWeight: FontWeight.w500),
                    ),
                  ),
                  SizedBox(height: mediaQuerySize.height * 0.02),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.06),
                    child: Text('Enter your Email Address to receive email address.', textAlign: TextAlign.center, style: AppTextstyles.simpleText().copyWith(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.blackColor)),
                  ),
                  SizedBox(height: mediaQuerySize.height * 0.01),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.1),
                    child: PinCodeTextField(
                      keyboardType: TextInputType.number,
                      controller: pinCodeController,
                      appContext: context,
                      length: 4,
                      obscureText: false,
                      animationType: AnimationType.fade,
                      animationDuration: Duration(milliseconds: 300),
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        inactiveColor: Color(0xffD1D1D1),
                        borderRadius: BorderRadius.circular(15),
                        fieldWidth: mediaQuerySize.width * 0.14,
                        selectedColor: AppColors.buttonColor,
                      ),
                    ),
                  ),
                  SizedBox(height: mediaQuerySize.height * 0.03),
                  Obx(
                    () => CustomButton(
                        // isLoading: authController.otpCodeLoading.value,
                        width: mediaQuerySize.width,
                        name: 'Continue',
                        isEnabled: controller.isButtonEnabled.value,
                        onTap: () async {
                          if (pinCodeController.text.length < 4) {
                            showErrorSnackbar('Please enter full pin code');
                          } else {
                            Get.to(() => SuccessfullyPasswordResetted());
                            // await authController.verifyOtpController(email: widget.email ?? '', otpCode: pinCodeController.text).then(
                            //   (value) {
                            //     if (value == true) {
                            //       Get.to(() => ProofIdentityScreen());
                            //     }
                            //   },
                            // );
                          }
                        }),
                  ),
                  SizedBox(height: mediaQuerySize.height * 0.03),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
