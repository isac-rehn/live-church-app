import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:live_curch_app/Controller/utils/app_colors.dart';
import 'package:live_curch_app/Controller/utils/app_textstyles.dart';

class MyProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    Widget sectionHeader(String title, {VoidCallback? onEdit, Widget? icon}) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            if (icon != null) icon,
            if (icon != null) SizedBox(width: 6),
            Text(title, style: AppTextstyles.simpleTextMedium().copyWith(color: Colors.black, fontWeight: FontWeight.bold)),
          ]),
          GestureDetector(
            onTap: onEdit,
            child: Text("Edit", style: AppTextstyles.simpleText().copyWith(color: Colors.black54)),
          )
        ],
      );
    }

    Widget itemRow(String label, String value) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextstyles.simpleText().copyWith(color: Colors.black)),
            Text(value, style: AppTextstyles.simpleText().copyWith(color: Colors.black)),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.secondaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.secondaryColor,
        title: Text("My Profile", style: AppTextstyles.simpleTextBold().copyWith(color: Colors.black)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))),
        margin: EdgeInsets.only(top: 20),
        child: Padding(
          padding: EdgeInsets.all(size.width * 0.05),
          child: ListView(
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: size.width * 0.09,
                        backgroundColor: Colors.grey.shade300,
                        child: Icon(Icons.person, size: size.width * 0.09, color: Colors.white),
                      ),
                      Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            height: size.width * 0.06,
                            width: size.width * 0.06,
                            decoration: BoxDecoration(border: Border.all(color: Colors.black12.withOpacity(0.1)), shape: BoxShape.circle, color: Colors.white),
                            child: Icon(Icons.edit, size: size.width * 0.035, color: Colors.grey),
                          ))
                    ],
                  ),
                  SizedBox(width: size.width * 0.04),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Sotiriosch", style: AppTextstyles.simpleTextMedium().copyWith(color: Colors.black)),
                      Text("Sotiriosch@gmail.com", style: AppTextstyles.simpleText().copyWith(color: Colors.black54)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.03),

              // Personal Info
              sectionHeader("Personal Information", onEdit: () {}, icon: Icon(Icons.person)),
              SizedBox(height: 10),
              itemRow("Name", "Sotiriosch"),
              itemRow("Email account", "name@gmail.com"),
              itemRow("Mobile number", "+152 21 234 5678"),
              itemRow("Location", "United States"),
              Divider(height: 30),

              // Subscription
              sectionHeader("Subscription", onEdit: () {}, icon: SvgPicture.asset('assets/svgs/subscribe.svg')),
              SizedBox(height: 10),
              itemRow("Status", "Active"),
              itemRow("Renewal Date", "June 15, 2024"),
              itemRow("Payment Method", "Apple Pay"),
              Divider(height: 30),

              // Privacy
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    Icon(Icons.lock_outline),
                    SizedBox(width: 6),
                    Text("Privacy & Security", style: AppTextstyles.simpleTextMedium().copyWith(color: Colors.black, fontWeight: FontWeight.bold)),
                  ])
                ],
              ),
              ListTile(
                title: Text("Change Password", style: AppTextstyles.simpleText().copyWith(color: Colors.black)),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
                contentPadding: EdgeInsets.zero,
                onTap: () {},
              ),
              ListTile(
                title: Text("Log out", style: AppTextstyles.simpleText().copyWith(color: Colors.black)),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
                contentPadding: EdgeInsets.zero,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
