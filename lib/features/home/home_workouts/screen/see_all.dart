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

class SeeAllPage extends StatefulWidget {
  const SeeAllPage({Key? key}) : super(key: key);

  @override
  State<SeeAllPage> createState() => _SeeAllPageState();
}

class _SeeAllPageState extends State<SeeAllPage> {
  late Future<List<User>> _usersFuture;

  @override
  void initState() {
    super.initState();
    _usersFuture = _fetchUsers();
  }

  Future<List<User>> _fetchUsers() async {
    final token = await StorageService.token;
    if (token == null) {
      Get.snackbar('Error', 'No authentication token found. Please log in again.');
      Get.toNamed('/login');
      throw Exception('No authentication token found');
    }

    final response = await http.get(
      Uri.parse('$baseurl/users?skip=0&take=30'),
      headers: {'Authorization': 'Bearer $token'},
    );

    print('GET users response: ${response.statusCode} - ${response.body}');

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final welcome = Welcome.fromJson(json);
      return welcome.users;
    } else {
      Get.snackbar('Error', 'Failed to load users: ${response.statusCode}');
      throw Exception('Failed to load users: ${response.statusCode} - ${response.body}');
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
      body: FutureBuilder<List<User>>(
        future: _usersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.greenbutton),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: getTextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackColor,
                ),
              ),
            );
          } else if (snapshot.hasData && snapshot.data != null) {
            final users = snapshot.data!;
            if (users.isEmpty) {
              return Center(
                child: Text(
                  'No users found',
                  style: getTextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackColor,
                  ),
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                final isVerified = user.isPremium; // Use isPremium for verification
                return Container(
                  margin: const EdgeInsets.only(bottom: 12.0),
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBackground,
                    borderRadius: BorderRadius.circular(12.0),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.blackColor.withOpacity(0.1),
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
                                  errorBuilder: (context, error, stackTrace) => Text(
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
                          children: [
                            Row(
                              children: [
                                Text(
                                  user.name,
                                  style: getTextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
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
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Text(
                                  _cleanDisplayName(user.displayName),
                                  style: getTextStyle(
                                    fontSize: 14,
                                    color: AppColors.blackText,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '•',
                                  style: getTextStyle(
                                    fontSize: 14,
                                    color: AppColors.blackText,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${user.posts.length} Posts',
                                  style: getTextStyle(
                                    fontSize: 14,
                                    color: AppColors.blackText,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          // TODO: Implement follow functionality
                          Get.snackbar('Info', 'Follow functionality not implemented yet');
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.greenbutton,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Follow',
                            style: getTextStyle(
                              color: AppColors.primaryBackground,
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
            );
          } else {
            return Center(
              child: Text(
                'No users available',
                style: getTextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackColor,
                ),
              ),
            );
          }
        },
      ),
    );
  }
}