// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';

class Posts_card extends StatelessWidget {
  final String title;
  final String date;
  final String hashtag;
  final String likes;
  final String comments;
  final String views;

  const Posts_card({
    super.key,
    required this.title,
    required this.date,
    required this.likes,
    required this.comments,
    required this.views,
    required this.hashtag,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Row(
          children: [
            // Image with Play Button overlay
            Container(
              width: 100,
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: AssetImage(
                    'assets/images/gympost.jpg',
                  ), // Replace with actual image path
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(width: 10),

            // Post content and stats
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date and More Options
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          date,
                          style: getTextStyle(
                            fontSize: 12,
                            color: AppColors.textColor,
                          ),
                        ),
                        Icon(Icons.more_horiz, color: AppColors.textColor),
                      ],
                    ),
                    SizedBox(height: 52),

                    // Post Content
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: getTextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 4),

                            // Hashtags
                            Text(
                              hashtag,
                              style: getTextStyle(
                                fontSize: 14,
                                color: AppColors.backgroundDark,
                              ),
                            ),
                            SizedBox(height: 12),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    // Action buttons (like, comment, share, views)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              IconPath.heart,
                              width: 14,
                              height: 14,
                            ),
                            SizedBox(width: 4),
                            Text(
                              likes,
                              style: getTextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textColor,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(
                              IconPath.chat,

                              width: 14,
                              height: 14,
                            ),
                            SizedBox(width: 4),
                            Text(
                              comments,
                              style: getTextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textColor,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(
                              IconPath.share1,
                              width: 14,
                              height: 14,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '123',
                              style: getTextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textColor,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(
                              IconPath.eye,
                              width: 14,
                              height: 14,
                            ),
                            SizedBox(width: 4),
                            Text(
                              views,
                              style: getTextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
