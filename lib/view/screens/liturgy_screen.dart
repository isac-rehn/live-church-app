import 'package:flutter/material.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/View/widgets/custom_button.dart';

class LiturgyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xffD4AC2B),
      appBar: AppBar(
        backgroundColor: const Color(0xffD4AC2B),
        title: Text("View Liturgy",
            style:
                AppTextstyles.simpleTextBold().copyWith(color: Colors.black)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: Container(
          decoration: const BoxDecoration(
              color: AppColors.secondaryColor,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                topLeft: Radius.circular(20),
              )),
          child: Padding(
            padding: EdgeInsets.all(size.width * 0.06),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("St. Mary Magdalene",
                    style: AppTextstyles.simpleTextBold()
                        .copyWith(color: Colors.black)),
                Text("Sunday, May 22, 2025",
                    style: AppTextstyles.simpleTextMedium()
                        .copyWith(color: Colors.black54)),
                SizedBox(height: size.height * 0.04),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // const SizedBox(width: 8),
                    Text("Font Size",
                        style: AppTextstyles.simpleTextMedium()
                            .copyWith(color: Colors.black)),
                    Text("5"),
                  ],
                ),
                Slider(
                  value: 0.1,
                  onChanged: (v) {},
                  activeColor: AppColors.buttonColor,
                  padding: EdgeInsets.all(0),
                ),
                const SizedBox(height: 30),
                Container(
                  padding: EdgeInsets.all(size.width * 0.04),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: size.height * 0.01),
                      Text(
                        "In The Beginning Was The Word, And The Word Was With God, And The Word Was God...\n"
                        "Blessed Is The Kingdom Of The Father And Of The Son And Of The Holy Spirit...\n"
                        "Let Us Attend. Peace Be Unto All...\n"
                        "Let Us Pray To The Lord. Lord, Have Mercy...",
                        style: AppTextstyles.simpleText()
                            .copyWith(color: Colors.black87, fontSize: 20),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.04),
                // Container(
                //   padding: EdgeInsets.all(size.width * 0.04),
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(12),
                //     boxShadow: const [
                //       BoxShadow(color: Colors.black12, blurRadius: 5)
                //     ],
                //   ),
                //   child:
                Column(
                  children: [
                    SliderTheme(
                      data: SliderThemeData(
                        thumbShape:
                            RoundSliderThumbShape(enabledThumbRadius: 6),
                      ),
                      child: Slider(
                          padding: EdgeInsets.all(0),
                          value: 0.8,
                          onChanged: (v) {},
                          activeColor: AppColors.buttonColor),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("0:52",
                            style: AppTextstyles.simpleTextMedium()
                                .copyWith(color: Colors.black)),
                        Text("2:13:56",
                            style: AppTextstyles.simpleTextMedium()
                                .copyWith(color: Colors.black)),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const Icon(Icons.replay_10),
                        const Icon(Icons.pause_circle_filled, size: 40),
                        const Icon(Icons.forward_10),
                      ],
                    )
                  ],
                ),
                // ),
                SizedBox(height: size.height * 0.02),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //   children: [
                //     Expanded(
                //       child: CustomButton(
                //         name: "English",
                //         onTap: () {},
                //         color: Colors.black,
                //         height: size.height * 0.06,
                //       ),
                //     ),
                //     SizedBox(width: size.width * 0.02),
                //     Expanded(
                //       child: CustomButton(
                //         name: "Original",
                //         onTap: () {},
                //         color: Colors.white,
                //         textStyle: AppTextstyles.simpleTextMedium()
                //             .copyWith(color: Colors.black),
                //         height: size.height * 0.06,
                //       ),
                //     ),
                //     SizedBox(width: size.width * 0.02),
                //     Expanded(
                //       child: CustomButton(
                //         name: "Greek",
                //         onTap: () {},
                //         color: Colors.white,
                //         textStyle: AppTextstyles.simpleTextMedium()
                //             .copyWith(color: Colors.black),
                //         height: size.height * 0.06,
                //       ),
                //     ),
                //   ],
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
