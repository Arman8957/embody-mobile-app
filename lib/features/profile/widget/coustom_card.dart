import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';

class CoustomCard extends StatelessWidget {
  const CoustomCard({
    super.key,
    required this.value,
    required this.title,
    // this.icon,
    // this.width,
    // this.subtitle,
    // this.iconheight,
    // this.iconwidth,
    required this.color,
    required this.borderColor,
  });
  final String title;
  // final String? subtitle;
  // final double? width;
  final String value;
  // final String? icon;
//  final  double? iconheight;
//   final  double? iconwidth;
  final Color color;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105,
      height: 72,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // SvgPicture.asset(
                //   icon??'',
                //   width: 20,
                //   height: 20,
                // ),
                const SizedBox(width: 8),
                Text(
                  value,
                  style: getTextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.blackColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: getTextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ],
                ),
                // Row(
                //   children: [
                //     Padding(
                //       padding: const EdgeInsets.only(right: 16),
                //       child: Text(
                //         subtitle ?? '',
                //         style: getTextStyle(
                //           fontSize: 12,
                //           fontWeight: FontWeight.w500,
                //           color: Colors.blueAccent,
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
