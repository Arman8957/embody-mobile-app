import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/profile/FriendsProfile/widgets.dart/dropdown_card.dart';
import 'package:michaelcurranmc/features/profile/widget/profile_appbar.dart';
import 'package:michaelcurranmc/features/profile/widget/friends_tabbaritem.dart';

class FriendsProfile extends StatelessWidget {
  const FriendsProfile({super.key});

  @override
  Widget build(BuildContext context) {
    // double width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: profileappbar(
          title: "Michael Curran",
          onTap: () {
            Navigator.pop(context);
          },
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Image.asset(
                    ImagePath.coverpic,
                    width: double.infinity,
                    height: 124,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 65,
                    left: MediaQuery.of(context).size.width / 6 - 87 / 2,

                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primaryBackground,
                          width: 4,
                        ),
                      ),
                      child: Image.asset(
                        ImagePath.profilepic,
                        width: 87,
                        height: 87,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 15),
                                Text(
                                  'James David',
                                  style: getTextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  '@jamesfisher',
                                  style: getTextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Image.asset(
                                ImagePath.check,
                                width: 16,
                                height: 16,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                backgroundColor: AppColors.backgroundLight,
                                side: BorderSide(color: AppColors.borderColor),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: FittedBox(
                                child: Text(
                                  'Following',
                                  style: getTextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                              ),
                            ),
                            Friends_dropdowncard(),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 70),
                  Container(
                    color: AppColors.backgroundLight,
                    child: TabBar(
                      labelColor: AppColors.logoBg,
                      unselectedLabelColor: AppColors.blackText,
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.primaryBackground,
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      indicatorPadding: EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: 6,
                      ),
                      indicatorWeight: 2,
                      indicatorSize: TabBarIndicatorSize.tab,
                      tabs: [
                        Tab(text: 'Overview'),
                        Tab(text: 'Posts'),
                        Tab(text: 'Friends'),
                      ],
                    ),
                  ),
                ],
              ),
              FriendsTabbaritem(),
            ],
          ),
        ),
      ),
    );
  }
}
