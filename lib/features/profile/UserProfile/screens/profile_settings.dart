import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/payment/screen/subscription.dart';
import 'package:michaelcurranmc/features/profile/widget/premium_button.dart';
import 'package:michaelcurranmc/features/profile/widget/profile_appbar.dart';
import 'package:michaelcurranmc/features/profile/widget/customdropdown.dart';

class ProfileSettings extends StatelessWidget {
  const ProfileSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      // Pass the title and onTap callback to the CustomAppBar
      appBar: profileappbar(
        title: "Settings", // Title for the app bar
        onTap: () {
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
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: _subscriptioncontainer(context),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

void showCustomAlertDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.white,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Are You Sure ?",
              style: getTextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: 12,
            ),
            Text(
              "Are you sure want to cancel this subscription?",
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        actions: [
          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        height: 40,
                        alignment: Alignment.center,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.error,
                        ),
                        child: Text(
                          "Yes",
                          style: getTextStyle(
                            color: AppColors.primaryBackground,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        height: 40,
                        alignment: Alignment.center,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.greenbutton,
                        ),
                        child: Text(
                          "No",
                          style: getTextStyle(
                            color: AppColors.primaryBackground,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
    },
  );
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
        _buildrow(
          context,
          text: "Edit Profile",
          icon: "assets/icons/usersetting.svg",
        ),
        _buildrow(
          context,
          text: "Change Password",
          icon: "assets/icons/keys.svg",
        ),
        _buildrow(
          context,
          text: "Delete Account",
          icon: "assets/icons/delete.svg",
        ),

        // ),
      ],
    ),
  );
}

Widget _subscriptioncontainer(BuildContext context) {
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
                    "Subscription",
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
        _buildrow1(context, text: "Edit Profile", elements: PremiumButton(
          onTap: () {
           Get.to(() => Subscription());
          },
        )),
        _buildrow1(
          context,
          text: "Amount",
          elements: Text(
            "\$25.00/Month",
            style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
        _buildrow1(
          context,
          text: "Renew",
          elements: Text(
            "Aug 25",
            style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: _buildrow1(
            context,
            cancel: "Cancel Subscription",
            elements: Text(''),
            cancelTap: () {
              showCustomAlertDialog(context);
            },
          ),
        ),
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

Widget _buildrow1(
  BuildContext context, {
  String? text,
  Widget? elements,
  VoidCallback? onTap,
  String? cancel,
  VoidCallback? cancelTap,
}) {
  return Padding(
    padding: const EdgeInsets.only(left: 12.0, right: 12, top: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: onTap,
              child: Text(
                text ?? '',
                style: getTextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            elements!,
          ],
        ),
        InkWell(
          onTap: cancelTap,
          child: Text(
            cancel ?? '',
            style: getTextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.error,
            ),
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
        SizedBox(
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
