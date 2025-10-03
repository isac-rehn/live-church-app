import 'package:flutter/material.dart';
import 'package:live_curch_app/view/widgets/arrow_back_button.dart';
import 'package:live_curch_app/view/widgets/customField.dart';
import 'package:live_curch_app/view/widgets/custom_button.dart';

class SignInScreen extends StatelessWidget {
  bool isPoster;
  SignInScreen({super.key, required this.isPoster});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        child: Column(
          children: [
            ArrowBackButton(),
            SizedBox(
              height: mediaQuerySize.height * 0.06,
            ),
            Center(
                child: Text(
              'Verify your Email',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            )),
            SizedBox(
              height: mediaQuerySize.height * 0.02,
            ),
            Text(
              'Enter your Email Address to receive ',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
            SizedBox(
              height: mediaQuerySize.height * 0.01,
            ),
            Text(
              'a code. ',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
            SizedBox(
              height: mediaQuerySize.height * 0.03,
            ),
            CustomField(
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
            CustomButton(name: 'Send Code'),
          ],
        ),
      )),
    );
  }
}
