import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:live_curch_app/Controller/getxControllers/dropdown_controller.dart';
import 'package:live_curch_app/Controller/getxControllers/otp_verifi_cpntroller.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/View/widgets/custom_button.dart';
import 'package:live_curch_app/view/screens/subscription_screen.dart';
import 'package:live_curch_app/view/widgets/common_card.dart';

class LibraryScreen extends StatelessWidget {
  @override
  DropdownController dropdownController = Get.put(DropdownController());

  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Color(0xffD4AC2B),
      appBar: AppBar(
        backgroundColor: Color(0xffD4AC2B),
        title: Text(
            dropdownController.isEnglish.value ? " Archive" : "Αποθηκευμένα",
            style:
                AppTextstyles.simpleTextBold().copyWith(color: Colors.black)),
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
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              commonCard(
                title: dropdownController.isEnglish.value
                    ? '🕊 Pascha Liturgy'
                    : "Κυριακάτικη Λειτουργία",
                subTitle: dropdownController.isEnglish.value
                    ? 'April 20, 2025'
                    : "7 Ιουνίου 2025",
                onTap: () {
                  showPremiumDialog(context);
                },
              ),
              commonCard(
                title: dropdownController.isEnglish.value
                    ? '🎶 Byzantine Chant Audio'
                    : "Κυριακάτικη Λειτουργία",
                subTitle: dropdownController.isEnglish.value
                    ? 'Various Dates'
                    : "15 Ιουνίου 2025",
                onTap: () {
                  showPremiumDialog(context);
                  
                },
              ),
              commonCard(
                title: dropdownController.isEnglish.value
                    ? "📖 Saints' Lives"
                    : "Κυριακάτικη Λειτουργία",
                subTitle: dropdownController.isEnglish.value
                    ? 'Biographies & Readings'
                    : "15 Ιουνίου 2025",
                onTap: () {
                  showPremiumDialog(
                    context,
                  );
                },
              ),
            ]),
          ),
        ),
      ),
    );
  }

  void showPremiumDialog(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: EdgeInsets.all(size.width * 0.05),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("🔒 Premium Content",
                style: AppTextstyles.simpleTextMedium().copyWith(
                    color: Colors.black, fontWeight: FontWeight.bold)),
            SizedBox(height: size.height * 0.015),
            Text('This liturgy is available to premium users only.',
                style: AppTextstyles.simpleText()
                    .copyWith(color: Colors.black, fontSize: 14)),
            Text(
                'Subscribe to unlock all weekly liturgies, audio, and feast day content.',
                style: AppTextstyles.simpleText()
                    .copyWith(color: Colors.black, fontSize: 14)),
            Text('Only €2.99/month via Google Play & App Store',
                style: AppTextstyles.simpleText()
                    .copyWith(color: Colors.black, fontSize: 14)),
            SizedBox(height: size.height * 0.03),
            CustomButton(
              name: "Upgrade Now",
              onTap: () {
                Get.to(() => SubscriptionScreen());
              },
              height: size.height * 0.055,
            )
          ],
        ),
      ),
    );
  }
}
