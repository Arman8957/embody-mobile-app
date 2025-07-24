import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';

class HomeSearchPage extends StatefulWidget {
  const HomeSearchPage({super.key});

  @override
  State<HomeSearchPage> createState() => _HomeSearchPageState();
}

  final TextEditingController _searchController = TextEditingController();

  void _removeFromHistory(int index) {
    setState(() {
      _searchHistory.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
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
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 40,
                              minHeight: 40,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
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
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
    );
  }
}
