import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'home_page/home_page.dart';
import 'home_pagevideo/home_pagevideo.dart';// Import your HomePage widget

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 70,
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right:86),
              child: Container(
                width: 173,
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFDEF7E4),
                ),
                alignment: Alignment.center,
                child: TabBar(
                  controller: _tabController,
                  labelColor: Colors.green,
                  unselectedLabelColor: Colors.black,
                  labelPadding: EdgeInsets.zero,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorColor: Colors.transparent,
                  indicatorWeight: 0,
                  indicator: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(5),
                    border: null,
                  ),
                  tabs: const [
                  Tab(
                    child: Center(
                      child: SizedBox(
                        width: 90,
                        height: 36,
                        child: Center(
                            child:
                        Text('Workouts')),
                      ),
                    ),
                  ),
                    Tab(
                      child: SizedBox(
                        width: 90,
                        height: 36,
                        child: Center(child: Text('Videos')),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                const SizedBox(width: 20),
                Image.asset(
                  IconPath.search,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 20),
                Image.asset(
                  IconPath.notification,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          HomePage(), // This shows your Workouts page from home_page.dart
          HomePageVideo(),
        ],
      ),
    );
  }
}
