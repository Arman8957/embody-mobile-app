// // lib/features/home/home_workouts/controller/comment_controller.dart
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:michaelcurranmc/core/services/storage_service.dart';
// import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
// import 'package:michaelcurranmc/features/home/home_workouts/model/comment_model.dart';

// class CommentController with ChangeNotifier {
//   final String postId;

//   CommentController({required this.postId});

//   Map<String, dynamic>? _commentsData;
//   bool _isLoading = false;
//   String? _error;

//   Map<String, dynamic>? get commentsData => _commentsData;
//   bool get isLoading => _isLoading;
//   String? get error => _error;

//   int get totalComments => _commentsData?['totalComments'] ?? 0;
//   List<Comment> get comments {
//     final List<dynamic> rawComments = _commentsData?['comments'] ?? [];
//     final List<Comment> parsedComments = rawComments
//         .map((e) => Comment.fromJson(e))
//         .toList();
//     parsedComments.sort((a, b) => a.createdAt.compareTo(b.createdAt));
//     return parsedComments;
//   }

//   Future<void> fetchComments() async {
//     _isLoading = true;
//     _error = null;
//     notifyListeners();

//     try {
//       final token = await StorageService.token;
//       if (token == null) {
//         throw Exception('No authentication token found');
//       }

//       final response = await http.get(
//         Uri.parse('$baseurl/posts/$postId/comments?skip=0&take=50'),
//         headers: {'Authorization': 'Bearer $token'},
//       );

//       if (response.statusCode == 200) {
//         _commentsData = jsonDecode(response.body);
//       } else {
//         throw Exception('Failed to load comments: ${response.statusCode}');
//       }
//     } catch (e) {
//       _error = e.toString();
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }

//   Future<void> postComment(String content) async {
//     try {
//       final token = await StorageService.token;
//       if (token == null) {
//         throw Exception('No authentication token found');
//       }

//       final body = {'content': content};

//       final response = await http.post(
//         Uri.parse('$baseurl/posts/$postId/comment'),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode(body),
//       );

//       if (response.statusCode != 201 && response.statusCode != 200) {
//         throw Exception('Failed to post comment: ${response.statusCode}');
//       }

//       await fetchComments(); // Refresh comments after posting
//     } catch (e) {
//       _error = e.toString();
//       notifyListeners();
//       rethrow;
//     }
//   }

//   Future<void> postReply(String content, String parentId) async {
//     try {
//       final token = await StorageService.token;
//       if (token == null) {
//         throw Exception('No authentication token found');
//       }

//       final body = {'content': content, 'parent_id': parentId};

//       final response = await http.post(
//         Uri.parse('$baseurl/posts/$postId/comment'),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode(body),
//       );

//       if (response.statusCode != 201 && response.statusCode != 200) {
//         throw Exception('Failed to post reply: ${response.statusCode}');
//       }

//       await fetchComments(); // Refresh comments after posting
//     } catch (e) {
//       _error = e.toString();
//       notifyListeners();
//       rethrow;
//     }
//   }

//   String timeAgo(String dateStr) {
//     final date = DateTime.parse(dateStr);
//     final now = DateTime.now();
//     final diff = now.difference(date);

//     if (diff.inDays > 1) {
//       return '${diff.inDays} days ago';
//     } else if (diff.inDays == 1) {
//       return 'Yesterday';
//     } else if (diff.inHours > 1) {
//       return '${diff.inHours} hours ago';
//     } else if (diff.inHours == 1) {
//       return '1 hour ago';
//     } else if (diff.inMinutes > 1) {
//       return '${diff.inMinutes} minutes ago';
//     } else if (diff.inMinutes == 1) {
//       return '1 minute ago';
//     } else {
//       return 'Just now';
//     }
//   }
// }
