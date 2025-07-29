import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:michaelcurranmc/features/profile/widget/custom_appbar.dart';
import 'package:michaelcurranmc/features/profile/widget/customdropdown.dart';

class ProfileSettings extends StatelessWidget {
  const ProfileSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Pass the title and onTap callback to the CustomAppBar
<<<<<<< HEAD
      appBar: profileappbar(
=======
      appBar: CustomAppBar(
>>>>>>> 269e7278eecb92c3305a7e333be7e09f2ff261ec
        title: "Settings", // Title for the app bar
        onTap: () {
          // Action when the back button is pressed
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(20),
              child: _custom_container(context),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: _privacysection(context, title: "Privacy"),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: _notificationsection(context, title: "Notifications"),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _custom_container(BuildContext context) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.primaryBackground,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.centerLeft,
                height: 52,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade300, width: 1),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: AppColors.containerColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 12.0),
                  child: Text(
                    "Account",
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        _buildrow(context, text: "Edit Profile", icon: IconPath.usersetting),
        _buildrow(context, text: "Change Password", icon: IconPath.key),
        _buildrow(context, text: "Delete Account", icon: IconPath.delete),

        // ),
      ],
    ),
  );
}

@override
Widget _buildrow(
  BuildContext context, {
  String? text,
  String? icon,
  VoidCallback? onTap,
}) {
  return Padding(
    padding: const EdgeInsets.only(left: 12.0, right: 12, top: 16),
    child: Row(
      children: [
        SvgPicture.asset(icon!),
        SizedBox(width: 8),
        TextButton(
          onPressed: onTap,
          child: Text(
            text!,
            style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    ),
  );
}

Widget _builddropdown(BuildContext context, {String? text}) {
  return Padding(
    padding: const EdgeInsets.only(left: 12.0, right: 12, top: 8),
    child: Row(
      children: [
        Text(
          text!,
          style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: CustomDropdown(),
        ),
      ],
    ),
  );
}

Widget _privacysection(BuildContext context, {String? title}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.primaryBackground,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.centerLeft,
                height: 52,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade300, width: 1),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: AppColors.containerColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 12.0),
                  child: Text(
                    title!,
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        _builddropdown(context, text: "Public Visibility"),
        _builddropdown(context, text: "Profile Visibility"),
        _builddropdown(context, text: "Who can follow you?"),

        // ),
      ],
    ),
  );
}

Widget _notificationsection(BuildContext context, {String? title}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.primaryBackground,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.centerLeft,
                height: 52,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade300, width: 1),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: AppColors.containerColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 12.0),
                  child: Text(
                    title!,
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        Container(
          height: 216,
          child: ListView.builder(
            itemBuilder: (context, index) => _notificationcard(),
            itemCount: 6,
          ),
        ),

        // ),
      ],
    ),
  );
}

Widget _notificationcard() {
  return Padding(
    padding: const EdgeInsets.only(left: 12.0, right: 12, top: 8),
    child: Row(
      children: [
        Checkbox(
          checkColor: Colors.transparent,
          side: BorderSide(color: AppColors.checkboxColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
            side: BorderSide(color: Colors.red),
          ),
          value: false,
          onChanged: (value) {},
        ),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Milestones",
              style: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 10),
            Text(
              "Lorem ipsum dolor sit amet",
              style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ],
    ),
  );
}
