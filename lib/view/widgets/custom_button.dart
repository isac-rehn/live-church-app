import 'package:flutter/material.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String name;
  Color color;
  TextStyle textStyle;
  Function()? onTap;
  final double? width;
  final bool isEnabled;
  bool isLoading;
  double? height;
  double? radius;
  bool prefixIcon;

  bool isIcon;
  Widget icon;
  CustomButton(
      {super.key,
      this.prefixIcon = false,
      this.height,
      this.radius,
      this.isLoading = false,
      required this.name,
      this.color = AppColors.buttonColor,
      this.textStyle = const TextStyle(color: AppColors.whiteColor, fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'medium'),
      this.onTap,
      this.width,
      this.isEnabled = false,
      this.icon = const SizedBox(),
      this.isIcon = false});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Container(
        width: width ?? mediaQuerySize.width,
        height: height ?? mediaQuerySize.height * 0.07,
        decoration: BoxDecoration(border: Border.all(color: AppColors.buttonColor), color: color, borderRadius: BorderRadius.circular(radius ?? 10)),
        child: GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.03),
            child: Row(
              mainAxisAlignment: isIcon ? MainAxisAlignment.spaceBetween : MainAxisAlignment.center,
              children: [
                prefixIcon ? icon : SizedBox(),
                Text(
                  name,
                  style: textStyle,
                ),
                isIcon ? icon : SizedBox()
              ],
            ),
          ),
        ));
  }
}
