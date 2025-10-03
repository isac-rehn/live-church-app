import 'package:flutter/material.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';

import '../widgets/custom_button.dart';

class FifthScreen extends StatelessWidget {
  const FifthScreen({super.key});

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
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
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
              Stack(
                children: [
                  CustomButton(
                    prefixIcon: true,
                    icon: Image.asset(
                      'assets/images/play_button.png',
                      scale: 1.2,
                    ),
                    name: ' Listen to the Sunday Liturgy',
                    radius: 10,
                    color: AppColors.buttonColor,
                    textStyle: AppTextstyles.simpleTextBold().copyWith(color: AppColors.secondaryColor),
                    onTap: () {},
                  ),
                  Positioned(top: 4, right: 10, child: Image.asset('assets/images/lock_icon.png'))
                ],
              ),
              const SizedBox(height: 30),
              Text("Next available liturgy:\n Sunday, July 21\n– St. Mary Magdalene", style: AppTextstyles.simpleTextBold().copyWith(color: AppColors.buttonColor, fontSize: 14)),
              const SizedBox(height: 30),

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
