import 'package:flutter/material.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';

import '../widgets/custom_button.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFD6AF43),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Language Selector
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('🇬🇷', style: TextStyle(fontSize: 18)),
                      SizedBox(width: 6),
                      Text('ΕΛ', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Logo and Title
              Center(child: Image.asset('assets/images/logos.png')),
              const SizedBox(height: 30),

              // Listen Button
              CustomButton(
                name: 'Listen to the Sunday Liturgy',
                radius: 10,
                color: AppColors.buttonColor,
                textStyle: AppTextstyles.simpleTextBold().copyWith(color: AppColors.secondaryColor),
                onTap: () {},
              ),
              const SizedBox(height: 30),

              // Daily Info
              Text('Daily Info',
                  style: AppTextstyles.simpleTextBold().copyWith(
                    color: AppColors.buttonColor,
                  )),
              const SizedBox(height: 5),
              Text(
                'Today: Sunday, July 21 - St. Mary Magdalene',
                style: AppTextstyles.simpleText().copyWith(color: AppColors.buttonColor),
              ),
              const SizedBox(height: 20),

              // What is read today
              Text('What is read today', style: AppTextstyles.simpleTextBold().copyWith(color: AppColors.buttonColor, fontSize: 15)),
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
                    Text('Get full access with a subscription', style: AppTextstyles.simpleTextBold().copyWith(color: AppColors.buttonColor, fontSize: 14)),
                    const SizedBox(height: 4),
                    Text(
                      'Unlock all features and content with a subscription.',
                      style: AppTextstyles.simpleText().copyWith(color: AppColors.buttonColor),
                    ),
                    const SizedBox(height: 10),
                    CustomButton(
                      name: 'Subscribe',
                      width: 100,
                      height: 40,
                      radius: 6,
                      color: AppColors.buttonColor,
                      textStyle: AppTextstyles.simpleText().copyWith(fontWeight: FontWeight.bold, color: AppColors.secondaryColor),
                      onTap: () {},
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
