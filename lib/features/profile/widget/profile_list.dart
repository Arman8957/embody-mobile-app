import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';

class ProfileListTile extends StatelessWidget {
  final String name;
  final String status;
  final String friends;
  final String workouts;
  final String avatarPath;
  final VoidCallback? onTap;

  // Constructor to pass the necessary data
  const ProfileListTile({
    super.key,
    required this.onTap,
    required this.name,
    required this.status,
    required this.friends,
    required this.workouts,
    required this.avatarPath,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: InkWell(
onTap:onTap ,
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
          child: Row(
            children: [
              // Avatar Circle with border
              CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(
                  ImagePath.gymimage,
                ), // Avatar image path
              ),
              SizedBox(width: 12),
        
              // Profile Information and Status
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name with Verification Icon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              name,
                              style: getTextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 4),
                            SvgPicture.asset(
                              IconPath.profilestatus,
                              width: 16,
                              height: 16,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(
                              size: 24,
                              Icons.more_vert_outlined,
                              color: AppColors.backgroundDark,
                            ),
                          ],
                        ),
                      ],
                    ),
        
                    SizedBox(height: 4),
                    // Status message
                    Text(
                      status,
                      style: getTextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.blueAccent,
                      ),
                    ),
                    SizedBox(height: 8),
                    // Stats (Friends and Workouts)
                    Row(
                      children: [
                        Text(
                          '$friends Friends',
                          style: getTextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor,
                          ),
                        ),
        
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0, right: 8),
                          child: CircleAvatar(
                            radius: 2,
                            backgroundColor: AppColors.textColor,
                          ),
                        ),
                        Text(
                          '$workouts Workouts',
                          style: getTextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
        
              // More options icon
            ],
          ),
        ),
      ),
    );
  }
}
