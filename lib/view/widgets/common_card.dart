import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/Controller/getxControllers/dropdown_controller.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';
import 'package:live_curch_app/view/widgets/custom_button.dart';

Widget commonCard(
    {required String title,
    required String subTitle,
    String? buttonText,
    dynamic Function()? onTap}) {
  DropdownController dropdownController = Get.put(DropdownController());
  return Card(
    color: Colors.white,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextstyles.simpleText().copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.blackColor),
          ),
          Text(
            subTitle,
            style: AppTextstyles.simpleText().copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: AppColors.blackColor),
          ),
          SizedBox(
            height: 15,
          ),
          CustomButton(
            name: dropdownController.isEnglish.value ? 'Play' : "Παίζω",
            onTap: onTap,
          )
        ],
      ),
    ),
  );
}
