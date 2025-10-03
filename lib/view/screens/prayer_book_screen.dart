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

class PrayerBookScreen extends StatelessWidget {
  @override
  DropdownController dropdownController = Get.put(DropdownController());

  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xffD4AC2B),
      appBar: AppBar(
        backgroundColor: const Color(0xffD4AC2B),
        title: Text(
            dropdownController.isEnglish.value
                ? " Prayer Book"
                : "Προσευχητάρι",
            style:
                AppTextstyles.simpleTextBold().copyWith(color: Colors.black)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: Container(
          height: size.height,
          decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                topLeft: Radius.circular(20),
              )),
          child: Padding(
            padding: EdgeInsets.all(size.width * 0.08),
            child: SingleChildScrollView(
              child: ListView.builder(
                shrinkWrap: true, // ✅ Important: size to content
                physics: NeverScrollableScrollPhysics(),
                itemCount: dropdownController.questions.length,
                itemBuilder: (context, index) {
                  return Obx(() {
                    bool isOpen =
                        dropdownController.openQuestionIndex.value == index;
                    return GestureDetector(
                      onTap: () {
                        dropdownController.toggleQuestion(index);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DropdwonQuestion(
                              text: dropdownController.isEnglish.value
                                  ? dropdownController.questions[index]
                                  : dropdownController.questionsEA[index],
                              icon: Icon(
                                isOpen
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                              ),
                            ),
                            Divider(),
                            if (isOpen)
                              AnswerContainer(
                                answer: dropdownController.isEnglish.value
                                    ? dropdownController.answers[index]
                                    : dropdownController.answersEA[index],
                              )
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DropdwonQuestion extends StatelessWidget {
  final String text;
  var icon;
  DropdwonQuestion({super.key, required this.text, this.icon});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Container(
        width: mediaQuerySize.width,
        height: mediaQuerySize.height * 0.07,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              icon ?? Icon(Icons.keyboard_arrow_down_rounded)
            ],
          ),
        ));
  }
}

class AnswerContainer extends StatelessWidget {
  final String answer;
  const AnswerContainer({super.key, required this.answer});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Container(
        width: mediaQuerySize.width,
        height: mediaQuerySize.height * 0.5,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Text(
              answer,
              style: TextStyle(fontSize: 18),
            ),
          ),
        ));
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:live_curch_app/Controller/getxControllers/otp_verifi_cpntroller.dart';
// import 'package:live_curch_app/Controller/utils/app_colors.dart';
// import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
// import 'package:live_curch_app/View/widgets/custom_button.dart';
// import 'package:live_curch_app/view/screens/morning_prayer_screen.dart';
// import 'package:live_curch_app/view/screens/subscription_screen.dart';
// import 'package:live_curch_app/view/widgets/common_card.dart';

// class PrayerBookScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;

//     return Scaffold(
//       backgroundColor: const Color(0xffD4AC2B),
//       appBar: AppBar(
//         backgroundColor: const Color(0xffD4AC2B),
//         title: Text(" Prayer Book",
//             style:
//                 AppTextstyles.simpleTextBold().copyWith(color: Colors.black)),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.only(top: 12.0),
//         child: Container(
//           decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 topRight: Radius.circular(20),
//                 topLeft: Radius.circular(20),
//               )),
//           child: Padding(
//               padding: EdgeInsets.all(size.width * 0.08),
//               child: Column(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       Get.to(() => MorningPrayerScreen());
//                     },
//                     child: const Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           "🕊️ Morning Prayer",
//                           style: TextStyle(fontSize: 18),
//                         ),
//                         Icon(Icons.arrow_forward_ios)
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Divider(),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "🌅 Evening Prayer",
//                         style: TextStyle(fontSize: 18),
//                       ),
//                       Icon(Icons.arrow_forward_ios)
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Divider(),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "🛌️ Prayer Before Sleep",
//                         style: TextStyle(fontSize: 18),
//                       ),
//                       Icon(Icons.arrow_forward_ios)
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Divider(),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "🛐 The Creed",
//                         style: TextStyle(fontSize: 18),
//                       ),
//                       Icon(Icons.arrow_forward_ios)
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Divider(),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "📿 The Lord's Prayer",
//                         style: TextStyle(fontSize: 18),
//                       ),
//                       Icon(Icons.arrow_forward_ios)
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Divider(),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                 ],
//               )),
//         ),
//       ),
//     );
//   }
// }
