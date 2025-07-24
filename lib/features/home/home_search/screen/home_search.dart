import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';

class HomeSearchPage extends StatefulWidget {
  const HomeSearchPage({super.key});

  @override
  State<HomeSearchPage> createState() => _HomeSearchPageState();
}

class _HomeSearchPageState extends State<HomeSearchPage>
    with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  bool _hasSearched = false;
  String _searchText = '';
  List<String> _searchHistory = ['Neha Mayumi', 'Jane Fisher', 'Emma White'];

  void _removeFromHistory(int index) {
    setState(() {
      _searchHistory.removeAt(index);
    });
  }

  void _handleSearch(String query) {
    if (query.trim().isEmpty) return;
    setState(() {
      _hasSearched = true;
      _searchText = query;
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
              // Search Bar Row
              Padding(
                padding:
                const EdgeInsets.only(left: 0, right: 16, top: 16, bottom: 8),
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
                          color: const Color(0xFFF0F0F0),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: _searchController,
                          autofocus: true,
                          onSubmitted: _handleSearch,
                          decoration: InputDecoration(
                            hintText: 'Search',
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(3),
                              child: Image.asset(
                                IconPath.search,
                                width: 28,
                                height: 28,
                                fit: BoxFit.contain,
                              ),
                            ),
                            suffixIcon: _hasSearched
                                ? IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                setState(() {
                                  _hasSearched = false;
                                  _searchController.clear();
                                });
                              },
                            )
                                : null,
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 40,
                              minHeight: 40,
                            ),
                            border: InputBorder.none,
                            contentPadding:
                            const EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Tab Bar (only if searched)
              if (_hasSearched)
                Container(
                  margin:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7FFF7),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE0F2E9)),
                  ),
                  child: TabBar(
                    labelColor: Colors.green,
                    unselectedLabelColor: Colors.black54,
                    indicator: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    labelStyle: const TextStyle(fontWeight: FontWeight.w600),
                    tabs: const [
                      Tab(text: 'Posts'),
                      Tab(text: 'Users'),
                      Tab(text: 'Workout'),
                    ],
                  ),
                ),

              // Content
              Expanded(
                child: _hasSearched
                    ? TabBarView(
                  children: [
                    _buildSearchResults("Posts"),
                    _buildSearchResults("Users"),
                    _buildSearchResults("Workout"),
                  ],
                )
                    : ListView.builder(
                  itemCount: _searchHistory.length,
                  itemBuilder: (context, index) {
                    final item = _searchHistory[index];
                    return ListTile(
                      leading: const Icon(Icons.access_time, size: 20),
                      title: Text(item),
                      trailing: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => _removeFromHistory(index),
                      ),
                      onTap: () {
                        _handleSearch(item); // Search directly
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults(String type) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.search),
          title: Text('$_searchText result $index ($type)'),
          subtitle: Text('Suggested content for $type'),
        );
      },
    );
  }
}
