import 'package:flutter/material.dart';

class SocialMediaIconsRow extends StatelessWidget {
  final String imgUrl;
  SocialMediaIconsRow({required this.imgUrl});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Container(
      //width: mediaQuerySize.width*0.2.w,
      padding: const EdgeInsets.all(25.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.black.withOpacity(0.07), image: DecorationImage(fit: BoxFit.cover, image: AssetImage(imgUrl))),
    );
  }
}


//  Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           IconButton(
//             icon: FaIcon(FontAwesomeIcons.google, color: Colors.red),
//             onPressed: () {
//               // Handle Google action
//             },
//           ),
//           IconButton(
//             icon: FaIcon(FontAwesomeIcons.facebook, color: Colors.blue),
//             onPressed: () {
//               // Handle Facebook action
//             },
//           ),
//           IconButton(
//             icon: FaIcon(FontAwesomeIcons.apple, color: Colors.black),
//             onPressed: () {
//               // Handle Apple action
//             },
//           ),
//         ],
//       ),