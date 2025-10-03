import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';

class CircleCheckBox extends StatelessWidget {
  final String text;
  final RxBool isChecked;
  final ValueChanged<bool>? onChanged;

  CircleCheckBox({
    Key? key,
    required this.text,
    required this.isChecked,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size mediaquerySize = MediaQuery.of(context).size;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            isChecked.value = !isChecked.value;
            if (onChanged != null) {
              onChanged!(isChecked.value);
            }
          },
          child: Obx(
            () => Container(
              height: mediaquerySize.height * 0.027,
              width: mediaquerySize.width * 0.05,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isChecked.value ? AppColors.buttonColor : Colors.white,
                border: Border.all(color: Colors.black.withOpacity(0.07), width: 2),
              ),
              child: isChecked.value
                  ? Center(
                      child: Icon(
                        Icons.check,
                        color: AppColors.whiteColor,
                        size: 12,
                      ),
                    )
                  : Center(
                      child: Icon(
                        Icons.cancel,
                        color: AppColors.blackColor,
                        size: 12,
                      ),
                    ),
            ),
          ),
        ),
        SizedBox(width: mediaquerySize.width * 0.03),
        Text(text, style: AppTextstyles.simpleText().copyWith(color: AppColors.blackColor, fontSize: 13)),
      ],
    );
  }
}
