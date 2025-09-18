// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:michaelcurranmc/features/home/home_notification/screen/home_notification.dart';
import 'package:michaelcurranmc/features/home/home_pagevideo/screen/home_pagevideo.dart';
import 'package:michaelcurranmc/features/home/home_workouts/widget/friend_card.dart';
import 'home_search/screen/home_search.dart';
import 'home_workouts/screen/home_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isFriendsCardVisible = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 70,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 173,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFDEF7E4),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                ),
                child: TabBar(
                  controller: _tabController,
                  labelColor: Colors.green,
                  unselectedLabelColor: Colors.black,
                  labelStyle: const TextStyle(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w500,
                    fontSize: 11,
                  ),
                  indicator: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorPadding: const EdgeInsets.all(4),
                  overlayColor: MaterialStateProperty.all(Colors.transparent),
                  dividerColor: Colors.transparent,
                  tabs: const [
                    Tab(child: Center(child: Text('Workouts'))),
                    Tab(child: Center(child: Text('Videos'))),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isFriendsCardVisible = !_isFriendsCardVisible;
                    });
                  },
                  child: Image.asset(IconPath.groupicon, width: 25, height: 25),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    Get.to(HomeSearchPage());
                  },
                  child: Image.asset(
                    IconPath.searchicon,
                    width: 25,
                    height: 25,
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    Get.to(HomeNotificationPage());
                  },
                  child: Image.asset(
                    IconPath.notificationicon,
                    width: 25,
                    height: 25,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          if (_isFriendsCardVisible) const FriendsCard(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [HomePage(), HomePageVideo()],
            ),
          ),
        ],
      ),
    );
  }
}
