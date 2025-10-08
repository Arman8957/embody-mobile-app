import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/profile/FriendsProfile/models/friend_profile_model.dart';
import 'package:michaelcurranmc/features/profile/FriendsProfile/widgets/dropdown_card.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/features/profile/widget/friends_tabbaritem.dart';
import 'package:michaelcurranmc/features/profile/widget/profile_appbar.dart';

class FriendsProfile extends StatefulWidget {
  final String friendId;
  final String? initialDisplayName;

  const FriendsProfile({
    super.key,
    required this.friendId,
    this.initialDisplayName,
  });

  @override
  State<FriendsProfile> createState() => _FriendsProfileState();
}

class _FriendsProfileState extends State<FriendsProfile> {
  late final ProfileController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<ProfileController>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadFriendData(widget.friendId, forceRefresh: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final FriendProfile? friend = controller.friendProfile.value;
      final bool loadingProfile =
          controller.isLoadingFriendProfile.value && friend == null;
      final String title = friend?.displayName.isNotEmpty == true
          ? friend!.displayName
          : (widget.initialDisplayName ?? 'Friend Profile');

      return DefaultTabController(
        length: 3,
        child: Scaffold(
          backgroundColor: AppColors.primaryBackground,
          appBar: profileappbar(
            title: title,
            onTap: () => Navigator.pop(context),
          ),
          body: loadingProfile
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _FriendHeader(friend: friend),
                      Container(
                        color: AppColors.backgroundLight,
                        child: TabBar(
                          labelColor: AppColors.logoBg,
                          unselectedLabelColor: AppColors.blackText,
                          indicator: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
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
                      FriendsTabbaritem(controller: controller),
                    ],
                  ),
                ),
        ),
      );
    });
  }
}

class _FriendHeader extends StatelessWidget {
  final FriendProfile? friend;

  const _FriendHeader({required this.friend});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final FriendProfile? data = friend;
    final String? coverUrl = data?.userImageBackurl;
    final String? avatarUrl = data?.userImageUrl;
    final String displayName = data?.displayName ?? 'Unknown';
    final String name =
        (data != null && data.name.isNotEmpty) ? data.name : displayName;
    final String bioValue = data?.bio ?? '';
    final String bio =
        bioValue.isNotEmpty ? bioValue : 'No bio available';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width: double.infinity,
                height: 124,
                child: coverUrl != null && coverUrl.isNotEmpty
                    ? Image.network(
                        coverUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Image.asset(
                          ImagePath.coverpic,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Image.asset(
                        ImagePath.coverpic,
                        fit: BoxFit.cover,
                      ),
              ),
              Positioned(
                top: 65,
                left: (width - 120) / 2,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryBackground,
                      width: 4,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: avatarUrl != null && avatarUrl.isNotEmpty
                        ? Image.network(
                            avatarUrl,
                            width: 120,
                            height: 120,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Image.asset(
                              ImagePath.profilepic,
                              width: 120,
                              height: 120,
                            ),
                          )
                        : Image.asset(
                            ImagePath.profilepic,
                            width: 120,
                            height: 120,
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    Text(
                      name,
                      style: getTextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.blackColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '@$displayName',
                      style: getTextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      bio,
                      style: getTextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.backgroundLight,
                      side: const BorderSide(color: AppColors.borderColor),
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
                  const Friends_dropdowncard(),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
