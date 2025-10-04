// ignore_for_file: deprecated_member_use, avoid_print

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/all_user_model.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SuggestedUserCard extends StatefulWidget {
  final User user;

  const SuggestedUserCard({super.key, required this.user});

  @override
  State<SuggestedUserCard> createState() => _SuggestedUserCardState();
}

class _SuggestedUserCardState extends State<SuggestedUserCard> {
  bool? isFollowing;
  bool isLoadingFollow = false;
  static Map<String, bool> _followStatus = {};

  @override
  void initState() {
    super.initState();
    _loadFollowStatus();
    _initializeFollowStatus();
  }

  Future<void> _loadFollowStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final followStatusJson = prefs.getString('follow_status');
    if (followStatusJson != null) {
      setState(() {
        _followStatus = Map<String, bool>.from(jsonDecode(followStatusJson));
      });
    }
  }

  Future<void> _saveFollowStatus() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('follow_status', jsonEncode(_followStatus));
  }

  void _initializeFollowStatus() {
    setState(() {
      isFollowing =
          widget.user.isFollowing ?? _followStatus[widget.user.id] ?? false;
    });
  }

  Future<void> _toggleFollow() async {
    final token = await StorageService.token;
    if (token == null) {
      Get.snackbar('Error', 'No authentication token found.');
      Get.toNamed('/login');
      return;
    }

    final currentFollowing = isFollowing ?? false;
    final url = currentFollowing
        ? '$baseurl/users/${widget.user.id}/unfollow'
        : '$baseurl/users/${widget.user.id}/follow';
    final method = currentFollowing ? http.delete : http.post;

    setState(() {
      isLoadingFollow = true;
    });

    try {
      final response = await method(
        Uri.parse(url),
        headers: {'Authorization': 'Bearer $token'},
      );

      print(
        '${currentFollowing ? 'DELETE' : 'POST'} follow response: ${response.statusCode} - ${response.body}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          isFollowing = !currentFollowing;
          _followStatus[widget.user.id] = !currentFollowing;
        });
        await _saveFollowStatus();
        Get.snackbar(
          'Success',
          currentFollowing
              ? 'User unfollowed successfully'
              : 'User followed successfully',
        );
      } else if (response.statusCode == 409) {
        setState(() {
          isFollowing = currentFollowing ? false : true;
          _followStatus[widget.user.id] = currentFollowing ? false : true;
        });
        await _saveFollowStatus();
        Get.snackbar(
          'Info',
          currentFollowing
              ? 'User is not followed on the server.'
              : 'You already follow this user.',
        );
      } else {
        Get.snackbar(
          'Error',
          'Failed to ${currentFollowing ? 'unfollow' : 'follow'} user: ${response.statusCode}',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
    } finally {
      setState(() {
        isLoadingFollow = false;
      });
    }
  }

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
    // Determine the button style based on the `isFollowing` state
    final Color buttonBackgroundColor = isFollowing == true
        ? const Color(0xFFF6FCF8)
        : const Color(0xff57C773);
    final Color buttonTextColor = isFollowing == true
        ? const Color(0xff57C773)
        : AppColors.primaryBackground;
    final BorderSide buttonBorder = isFollowing == true
        ? const BorderSide(color: Color(0xFFDEF7E4), width: 1)
        : BorderSide.none;

    return Container(
      width: 150,
     
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF6FCF8),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFA4E0B3)),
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
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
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
          const SizedBox(height: .5),
          Text(
            _cleanDisplayName(widget.user.displayName),
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Color(0xFF71717A),
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 126, // Specified width for the button
            height: 32, // Specified height for the button
            child: ElevatedButton(
              onPressed: isLoadingFollow ? null : _toggleFollow,
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonBackgroundColor,
                side: buttonBorder, // Add the border here
                padding: EdgeInsets.zero, // Remove default padding
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                elevation: 0,
              ),
              child: isLoadingFollow
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: AppColors.primaryBackground,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      isFollowing == true ? 'Unfollow' : 'Follow',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        color: buttonTextColor, // Change text color here
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
