import 'package:flutter/material.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/View/widgets/custom_button.dart';
import 'package:live_curch_app/view/widgets/common_card.dart';

class SubscriptionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Color(0xffD4AC2B),
      appBar: AppBar(
        backgroundColor: Color(0xffD4AC2B),
        title: Text("Subscribtion", style: AppTextstyles.simpleTextBold().copyWith(color: Colors.black)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: Container(
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                topLeft: Radius.circular(20),
              )),
          child: Padding(
            padding: EdgeInsets.all(size.width * 0.06),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(
                height: 15,
              ),
              Text(
                'Subscribe for Full Access',
                style: AppTextstyles.simpleText().copyWith(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.blackColor),
              ),
              SizedBox(
                height: 15,
              ),
              commonCard(
                  onTap: () {
                    // showPremiumDialog(context);
                  },
                  title: '🔓 Free Access',
                  subTitle: "Enjoy Sunday-only liturgies each week at no cost.",
                  buttonText: 'Continue'),
              commonCard(
                title: '✨ Premium Access',
                subTitle: 'Unlock all weekly liturgies, feast day content, and full audio for just €2.99/month.',
                buttonText: 'Continue',
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
