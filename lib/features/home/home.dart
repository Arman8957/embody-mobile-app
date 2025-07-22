import 'package:flutter/material.dart';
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
            Expanded(
              child: Container(
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TabBar(
                  controller: _tabController,
                  labelColor: Colors.green,
                  unselectedLabelColor: Colors.black,
                  indicator: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  tabs: const [
                    Tab(text: 'Workouts'),
                    Tab(text: 'Videos'),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 20),
            Icon(Icons.search, color: Colors.black),
            const SizedBox(width: 20),
            Icon(Icons.notifications_none, color: Colors.black),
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
