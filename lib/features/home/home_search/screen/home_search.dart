// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:michaelcurranmc/features/home/home_search/widget/search_widgets.dart';

class HomeSearchPage extends StatefulWidget {
  const HomeSearchPage({super.key});

  @override
  State<HomeSearchPage> createState() => _HomeSearchPageState();
}

class _HomeSearchPageState extends State<HomeSearchPage> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  bool _showTabs = false;

  final List<String> _searchHistory = ['Neha Mayumi', 'Jane Fisher', 'Emma White'];

  void _removeFromHistory(int index) {
    setState(() {
      _searchHistory.removeAt(index);
    });
  }

  void _submitSearch(String query) {
    if (query.trim().isEmpty) return;
    setState(() {
      _showTabs = true;
      if (!_searchHistory.contains(query)) {
        _searchHistory.insert(0, query);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.only(left: 0, right: 26, top: 16, bottom: 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: const Color(0xFFD2D6DB)),
                        ),
                        child: TextField(
                          controller: _searchController,
                          autofocus: true,
                          onSubmitted: _submitSearch,
                          decoration: InputDecoration(
                            hintText: 'Search',
                            prefixIcon: Image.asset(
                              IconPath.search,
                              width: 20,
                              height: 20,
                              color: const Color(0xFFD2D6DB),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 40,
                              minHeight: 40,
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                          style: const TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Tab Bar
              if (_showTabs)
                Container(
                  width: 343,
                  height: 49,
                  margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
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
                      labelColor: const Color(0xFF57C773),
                      unselectedLabelColor: const Color(0xFF3F3F46),
                      labelStyle: const TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),
                      indicator: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: Color(0xFFE5E7EB), width: 1),
                      ),
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorPadding: const EdgeInsets.all(5),
                      overlayColor: MaterialStateProperty.all(Colors.transparent),
                      dividerColor: Colors.transparent,
                      tabs: const [
                        Tab(child: Center(child: Text('Posts'))),
                        Tab(child: Center(child: Text('Users'))),
                        Tab(child: Center(child: Text('Workout'))),
                      ],
                    ),
                  ),
                ),

              // Tab Content or Suggestions
              Expanded(
                child: _showTabs
                    ? TabBarView(
                  children: [
                    SearchResults(query: _searchController.text, type: "Posts"),
                    SearchResults(query: _searchController.text, type: "Users"),
                    SearchResults(query: _searchController.text, type: "Workout"),
                  ],
                )
                    : SearchSuggestions(
                  searchHistory: _searchHistory,
                  onRemove: _removeFromHistory,
                  onSubmit: _submitSearch,
                  controller: _searchController,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
