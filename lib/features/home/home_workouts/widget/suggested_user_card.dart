import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/all_user_model.dart';
import 'package:get/get.dart';

class SuggestedUserCard extends StatefulWidget {
  final User user;

  const SuggestedUserCard({super.key, required this.user});

  @override
  State<SuggestedUserCard> createState() => _SuggestedUserCardState();
}

class _SuggestedUserCardState extends State<SuggestedUserCard> {
  bool isFollowing = false;

  String _getInitials(String name) {
    if (name.trim().isEmpty) return 'U';
    final parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + (parts.length > 1 ? parts[1][0] : '')).toUpperCase();
  }

  String _cleanDisplayName(String displayName) {
    return displayName.startsWith('@') ? displayName.substring(1) : displayName;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.logoBg,
            child: widget.user.userImageUrl.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.network(
                      widget.user.userImageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Text(
                        _getInitials(widget.user.name),
                        style: getTextStyle(
                          color: AppColors.primaryBackground,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  )
                : Text(
                    _getInitials(widget.user.name),
                    style: getTextStyle(
                      color: AppColors.primaryBackground,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  widget.user.name,
                  style: getTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (widget.user.isPremium) ...[
                const SizedBox(width: 4),
                Image.asset(ImagePath.check, width: 14, height: 14),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            _cleanDisplayName(widget.user.displayName),
            style: getTextStyle(fontSize: 12, color: AppColors.blackText),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() => isFollowing = !isFollowing);
                Get.snackbar(
                  'Info',
                  isFollowing
                      ? 'Following ${widget.user.name}'
                      : 'Unfollowed ${widget.user.name}',
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: isFollowing
                    ? AppColors.greenbutton
                    : AppColors.primaryBackground,
                backgroundColor: isFollowing
                    ? AppColors.primaryBackground
                    : AppColors.greenbutton,
                side: isFollowing
                    ? const BorderSide(color: AppColors.greenbutton)
                    : null,
                padding: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                textStyle: getTextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isFollowing
                      ? AppColors.greenbutton
                      : AppColors.primaryBackground,
                ),
              ),
              child: Text(isFollowing ? 'Unfollow' : 'Follow'),
            ),
          ),
        ],
      ),
    );
  }
}
