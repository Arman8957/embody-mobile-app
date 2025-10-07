// profile_controller.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/Get.dart' hide FormData, MultipartFile, Response;
import 'package:path/path.dart' as p;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/model/user_model.dart';

class ProfileController extends GetxController {
  Rx<User> user = Rx<User>(
    User(
      id: '',
      email: '',
      name: '',
      displayName: '',
      role: '',
      bio: '',
      userImageUrl: '',
      userImageBackurl: '',
      isPremium: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  );

  RxList<Post> posts = <Post>[].obs;
  Rx<NextCursor?> nextCursor = Rx<NextCursor?>(null);
  RxBool hasNextPage = false.obs;
  RxBool isFetchingPosts = false.obs;
  RxSet<String> seenPostIds = RxSet<String>();

  final Dio _dio = Dio();
  static const String _baseUrl = 'https://embody-michaelcurranmc.onrender.com';
  static const int _postsPerPage = 5;

  @override
  void onInit() async{
    super.onInit();
    initializeUser();
    
  }

  Future<void> initializeUser() async {
    try {
      final userId = await StorageService.userId;
      if (userId != null && userId.isNotEmpty) {
        user.value = user.value.copyWith(id: userId);
        await fetchUser();
        await fetchUserPosts();
      } else {
        Get.snackbar('Error', 'No user ID found. Please log in again.');
        Get.toNamed('/login');
      }
    } catch (e) {
      debugPrint('Error initializing user: $e');
    }
  }

  Future<void> fetchUser() async {
    try {
      String? token = await StorageService.token;
      if (token == null || token.isEmpty) {
        Get.snackbar('Error', 'No authentication token found.');
        Get.toNamed('/login');
        return;
      }

      if (user.value.id.isEmpty) {
        Get.snackbar('Error', 'No user ID found.');
        Get.toNamed('/login');
        return;
      }

      final response = await _dio.get(
        '$_baseUrl/users/${user.value.id}',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200) {
        user.value = User.fromJson(response.data);
      } else {
        Get.snackbar('Error', 'Failed to fetch user: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Get.snackbar(
        'Error',
        'Failed to fetch user: ${e.response?.data ?? e.message}',
      );
    }
  }

  Future<void> fetchUserPosts({
    String? afterId,
    DateTime? afterCreatedAt,
  }) async {
    try {
      if (isFetchingPosts.value) return;
      isFetchingPosts.value = true;

      String? token = await StorageService.token;
      if (token == null || token.isEmpty) {
        Get.snackbar('Error', 'No authentication token found.');
        Get.toNamed('/login');
        return;
      }

      if (user.value.id.isEmpty) {
        Get.snackbar('Error', 'No user ID found.');
        Get.toNamed('/login');
        return;
      }

      Map<String, dynamic> queryParams = {'limit': _postsPerPage};
      if (afterId != null && afterCreatedAt != null) {
        queryParams.addAll({
          'after_id': afterId,
          'after_created_at': afterCreatedAt.toIso8601String(),
        });
      }

      final response = await _dio.get(
        '$_baseUrl/posts/user/${user.value.id}',
        queryParameters: queryParams,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200) {
        UserPostModel model = UserPostModel.fromJson(response.data);
        List<Post> fetchedPosts = model.posts;
        if (afterId != null &&
            fetchedPosts.isNotEmpty &&
            fetchedPosts.first.id == afterId) {
          fetchedPosts = fetchedPosts.skip(1).toList();
        }
        if (afterId == null) {
          seenPostIds.clear();
          posts.clear();
        }
        List<Post> newPosts = fetchedPosts
            .where((p) => !seenPostIds.contains(p.id))
            .toList();
        posts.addAll(newPosts);
        newPosts.forEach((p) => seenPostIds.add(p.id));
        nextCursor.value = model.nextCursor;
        hasNextPage.value = model.hasNextPage && newPosts.isNotEmpty;
      } else {
        Get.snackbar('Error', 'Failed to fetch posts: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Get.snackbar(
        'Error',
        'Failed to fetch posts: ${e.response?.data ?? e.message}',
      );
    } finally {
      isFetchingPosts.value = false;
    }
  }

  Future<void> saveProfile({
    required String name,
    required String displayName,
    required String bio,
    DateTime? birthdate,
    String? gender,
    int? heightCm,
    int? weightKg,
  }) async {
    try {
      String? token = await StorageService.token;
      if (token == null || token.isEmpty) {
        Get.snackbar('Error', 'No authentication token found.');
        Get.toNamed('/login');
        return;
      }

      if (user.value.id.isEmpty) {
        Get.snackbar('Error', 'No user ID found.');
        Get.toNamed('/login');
        return;
      }

      final response = await _dio.put(
        '$_baseUrl/users/${user.value.id}',
        data: {
          'name': name,
          'displayName': displayName,
          'bio': bio,
          'birthdate': birthdate?.toIso8601String(),
          'gender': gender,
          'height_cm': heightCm,
          'weight_kg': weightKg,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        user.value = User.fromJson(response.data);
      } else {
        Get.snackbar('Error', 'Failed to save profile: ${response.statusCode}');
      }
    } on DioException catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save profile: ${e.response?.data ?? e.message}',
      );
    }
  }

  Future<void> updateProfileImage(bool isCoverPhoto, File imageFile) async {
    final userId = user.value.id;
    final url = '$_baseUrl/users/$userId';

    if (userId.isEmpty) {
      Get.snackbar('Error', 'No user ID found.');
      Get.toNamed('/login');
      return;
    }

    if (!await imageFile.exists()) {
      Get.snackbar('Error', 'File does not exist at path: ${imageFile.path}');
      return;
    }

    String? token;
    try {
      token = await StorageService.token;
      if (token == null || token.isEmpty) {
        Get.snackbar(
          'Error',
          'No authentication token found. Please log in again.',
        );
        Get.toNamed('/login');
        return;
      }

      String fileName = p.basename(imageFile.path);
      String fieldName = isCoverPhoto ? 'userImageBackurl' : 'userImageUrl';

      FormData formData = FormData.fromMap({
        fieldName: await MultipartFile.fromFile(
          imageFile.path,
          filename: fileName,
        ),
      });

      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
        ),
      );

      Response response = await _dio.put(
        url,
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      if (response.statusCode == 200) {
        try {
          final updatedUser = User.fromJson(response.data);
          user.value = updatedUser.copyWith(id: userId);
          Get.snackbar('Success', 'Image updated successfully!');
          await fetchUser();
        } catch (e) {
          Get.snackbar('Error', 'Failed to parse updated user data: $e');
        }
      } else {
        Get.snackbar('Error', 'Failed to upload image: ${response.statusCode}');
      }
    } on DioException catch (e) {
      String errorMessage = 'Failed to update image.';
      if (e.response != null) {
        errorMessage =
            'Failed to update image: ${e.response!.statusCode}. Server response: ${e.response!.data}';
        if (e.response!.statusCode == 401) {
          errorMessage = 'Unauthorized. Please log in again.';
          Get.toNamed('/login');
        } else if (e.response!.statusCode == 400) {
          errorMessage =
              'Invalid request: ${e.response!.data['message'] ?? 'Please check the file or server requirements.'}';
        }
      } else {
        errorMessage = 'Network error: ${e.message}';
      }
      Get.snackbar('Error', errorMessage);
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred: $e');
    }
  }

  Future<void> updatePremiumStatus(bool isPremium) async {
    try {
      String? token = await StorageService.token;
      if (token == null || token.isEmpty) {
        Get.snackbar('Error', 'No authentication token found.');
        Get.toNamed('/login');
        return;
      }

      if (user.value.id.isEmpty) {
        Get.snackbar('Error', 'No user ID found.');
        Get.toNamed('/login');
        return;
      }

      final response = await _dio.put(
        '$_baseUrl/users/${user.value.id}',
        data: {'isPremium': isPremium},
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        user.value = User.fromJson(response.data);
        Get.snackbar('Success', 'Premium status updated successfully!');
      } else {
        Get.snackbar(
          'Error',
          'Failed to update premium status: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update premium status: ${e.response?.data ?? e.message}',
      );
    }
  }
}
