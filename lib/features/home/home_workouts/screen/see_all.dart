import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/all_user_model.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SeeAllPage extends StatefulWidget {
  const SeeAllPage({super.key});

  @override
  State<SeeAllPage> createState() => _SeeAllPageState();
}

class _SeeAllPageState extends State<SeeAllPage> {
  final List<User> _users = [];
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  bool _hasMore = true;
  int _offset = 0;
  final int _limit = 10; // Load 10 users at a time
  Map<String, bool> _followStatus = {}; // Track follow status locally
  Map<String, bool> _isFollowLoading =
      {}; // Track loading state for follow/unfollow per user

  @override
  void initState() {
    super.initState();
    _fetchFollowing(); // Fetch server follow status first
    _loadFollowStatus(); // Load local follow status as fallback
    _fetchUsers();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _saveFollowStatus(); // Save follow status when leaving the page
    super.dispose();
  }

  Future<void> _fetchFollowing() async {
    final token = await StorageService.token;
    if (token == null) return;

    try {
      final response = await http.get(
        Uri.parse('$baseurl/users/following'),
        headers: {'Authorization': 'Bearer $token'},
      );

      print(
        'GET following response: ${response.statusCode} - ${response.body}',
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final followingIds = List<String>.from(json['following'] ?? []);
        setState(() {
          _followStatus = {for (var id in followingIds) id: true};
        });
        await _saveFollowStatus(); // Persist server-provided follow status
      } else {
        print('Failed to fetch following: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching following: $e');
    }
  }

  Future<void> _loadFollowStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final followStatusJson = prefs.getString('follow_status');
    if (followStatusJson != null) {
      setState(() {
        _followStatus = Map<String, bool>.from(jsonDecode(followStatusJson));
      });
    }
  }

  Future<void> _saveFollowStatus() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('follow_status', jsonEncode(_followStatus));
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
            _scrollController.position.maxScrollExtent &&
        !_isLoading &&
        _hasMore) {
      _fetchUsers();
    }
  }

  Future<void> _fetchUsers() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    final token = await StorageService.token;
    if (token == null) {
      Get.snackbar(
        'Error',
        'No authentication token found. Please log in again.',
      );
      Get.toNamed('/login');
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      final response = await http.get(
        Uri.parse('$baseurl/users?skip=$_offset&take=$_limit'),
        headers: {'Authorization': 'Bearer $token'},
      );

      print('GET users response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final welcome = Welcome.fromJson(json);
        final newUsers = welcome.users;

        if (newUsers.isEmpty || newUsers.length < _limit) {
          _hasMore = false;
        }

        setState(() {
          _users.addAll(newUsers);
          // Initialize follow status for new users
          for (var user in newUsers) {
            _followStatus[user.id] =
                user.isFollowing ?? _followStatus[user.id] ?? false;
            _isFollowLoading[user.id] = false; // Initialize loading state
          }
          _offset += newUsers.length;
          _isLoading = false;
        });
        await _saveFollowStatus();
      } else {
        Get.snackbar('Error', 'Failed to load users: ${response.statusCode}');
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFollow(String userId) async {
    final token = await StorageService.token;
    if (token == null) {
      Get.snackbar('Error', 'No authentication token found.');
      Get.toNamed('/login');
      return;
    }

    final isFollowing = _followStatus[userId] ?? false;
    final url = isFollowing
        ? '$baseurl/users/$userId/unfollow'
        : '$baseurl/users/$userId/follow';
    final method = isFollowing ? http.delete : http.post;

    setState(() {
      _isFollowLoading[userId] = true; // Show loading for this user
    });

    try {
      final response = await method(
        Uri.parse(url),
        headers: {'Authorization': 'Bearer $token'},
      );

      print(
        '${isFollowing ? 'DELETE' : 'POST'} follow response: ${response.statusCode} - ${response.body}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          _followStatus[userId] = !isFollowing;
        });
        await _saveFollowStatus();
        Get.snackbar(
          'Success',
          isFollowing
              ? 'User unfollowed successfully'
              : 'User followed successfully',
        );
      } else if (response.statusCode == 409) {
        // Handle conflict: Update local state to match server
        setState(() {
          _followStatus[userId] = isFollowing ? false : true;
        });
        await _saveFollowStatus();
        Get.snackbar(
          'Info',
          isFollowing
              ? 'User is not followed on the server.'
              : 'You already follow this user.',
        );
      } else {
        Get.snackbar(
          'Error',
          'Failed to ${isFollowing ? 'unfollow' : 'follow'} user: ${response.statusCode}',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
    } finally {
      setState(() {
        _isFollowLoading[userId] = false; // Hide loading for this user
      });
    }
  }

  String _getInitials(String name) {
    if (name.trim().isEmpty) return 'U';
    final parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + (parts.length > 1 ? parts[1][0] : '')).toUpperCase();
  }

  String _cleanDisplayName(String displayName) {
    return displayName.startsWith('@') ? displayName.substring(1) : displayName;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.blackColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'All Users',
          style: getTextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.blackColor,
          ),
        ),
        centerTitle: true,
      ),
      body: _users.isEmpty && _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.greenbutton),
            )
          : _users.isEmpty
          ? Center(
              child: Text(
                'No users found',
                style: getTextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackColor,
                ),
              ),
            )
          : ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              itemCount: _users.length + (_hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _users.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(
                        color: AppColors.greenbutton,
                      ),
                    ),
                  );
                }
                final user = _users[index];
                final isVerified = user.isPremium;
                final isFollowing = _followStatus[user.id] ?? false;
                final isLoadingFollow = _isFollowLoading[user.id] ?? false;
                return Container(
                  width: 342,
                  height: 84,
                  margin: const EdgeInsets.only(bottom: 12.0),
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBackground,
                    borderRadius: BorderRadius.circular(12.0),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.greenbutton.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.logoBg,
                        child: user.userImageUrl.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(24),
                                child: Image.network(
                                  user.userImageUrl,
                                  width: 48,
                                  height: 48,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Text(
                                        _getInitials(user.name),
                                        style: getTextStyle(
                                          color: AppColors.primaryBackground,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                ),
                              )
                            : Text(
                                _getInitials(user.name),
                                style: getTextStyle(
                                  color: AppColors.primaryBackground,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text(
                                  user.name,
                                  style: getTextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                if (isVerified)
                                  Image.asset(
                                    ImagePath.check,
                                    width: 16,
                                    height: 16,
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  _cleanDisplayName(user.displayName),
                                  style: getTextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF71717A),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '•',
                                  style: getTextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF71717A),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${user.posts.length} Posts',
                                  style: getTextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF71717A),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: isLoadingFollow
                            ? null
                            : () => _toggleFollow(user.id),
                        child: Container(
                          width: 63,
                          height: 32,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isFollowing
                                ? AppColors.blackColor.withOpacity(0.1)
                                : const Color(0xff57C773),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: isLoadingFollow
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Color.fromARGB(255, 7, 117, 35),
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  isFollowing ? 'Unfollow' : 'Follow',
                                  style: getTextStyle(
                                    color: isFollowing
                                        ? AppColors.blackColor
                                        : AppColors.primaryBackground,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
