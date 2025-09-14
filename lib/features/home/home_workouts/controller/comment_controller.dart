import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/comment_model.dart';

class CommentController extends ChangeNotifier {
  List<Comment> _comments = [];
  bool _isLoading = true;
  String? _error;
  final String postId;

  CommentController({required this.postId}) {
    _fetchAndBuildComments();
  }

  List<Comment> get comments => _comments;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get totalComments => _comments.length;

  Future<void> _fetchAndBuildComments() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final token = await StorageService.token;
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse('$baseurl/posts/$postId/comments?skip=0&take=50'),
        headers: {'Authorization': 'Bearer $token'},
      );

      print('GET comments response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final commentsData = Welcome.fromJson(json);
        final isNested = commentsData.comments.any((c) => c.replies.isNotEmpty);

        print('Comments are ${isNested ? "nested" : "flat"}');

        if (isNested) {
          commentsData.comments.sort(
            (a, b) => a.createdAt.compareTo(b.createdAt),
          );

          void sortReplies(Comment comment) {
            comment.replies.sort((a, b) => a.createdAt.compareTo(b.createdAt));
            for (var reply in comment.replies) {
              sortReplies(reply);
            }
          }

          for (var root in commentsData.comments) {
            sortReplies(root);
          }
          _comments = commentsData.comments;
        } else {
          _comments = _buildCommentTree(commentsData.comments);
        }

        _isLoading = false;
        notifyListeners();
      } else {
        throw Exception(
          'Failed to load comments: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Comment> _buildCommentTree(List<Comment> allComments) {
    final Map<String, Comment> commentMap = {
      for (var comment in allComments) comment.id: comment,
    };
    final List<Comment> rootComments = [];

    print(
      'All comments for tree building: ${allComments.map((c) => {"id": c.id, "content": c.content, "parentId": c.parentId}).toList()}',
    );

    for (var comment in allComments) {
      if (comment.parentId == null) {
        rootComments.add(comment);
      } else {
        final parent = commentMap[comment.parentId];
        if (parent != null) {
          parent.replies.add(comment);
        } else {
          print(
            'Warning: No parent found for comment ${comment.id} with parentId ${comment.parentId}',
          );
        }
      }
    }

    void sortReplies(Comment comment) {
      comment.replies.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      for (var reply in comment.replies) {
        sortReplies(reply);
      }
    }

    rootComments.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    for (var root in rootComments) {
      sortReplies(root);
    }

    print(
      'Built comment tree: ${rootComments.map((c) => {
        "id": c.id,
        "content": c.content,
        "replies": c.replies.map((r) => {"id": r.id, "content": r.content}).toList(),
      }).toList()}',
    );

    return rootComments;
  }

  Future<User?> _getCurrentUser() async {
    final token = await StorageService.token;
    if (token == null) return null;

    try {
      final response = await http.get(
        Uri.parse('$baseurl/user/profile'), // Adjust endpoint as per your API
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return User.fromJson(json); // Assumes user data is in the response root
      } else {
        print(
          'Failed to fetch user: ${response.statusCode} - ${response.body}',
        );
        return null;
      }
    } catch (e) {
      print('Error fetching user: $e');
      return null;
    }
  }

  Future<Comment> postMainComment(String content) async {
    if (content.trim().isEmpty) {
      throw Exception('Comment content cannot be empty');
    }

    final token = await StorageService.token;
    if (token == null) {
      throw Exception('No authentication token found');
    }

    // Fetch current user for optimistic update
    final currentUser = await _getCurrentUser();
    final tempId = DateTime.now().millisecondsSinceEpoch.toString();
    final newComment = Comment(
      id: tempId,
      content: content,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      parentId: null,
      replies: [],
      user: currentUser,
      userId: currentUser?.id ?? '',
      postId: postId,
    );

    // Add optimistically to the list
    _comments.insert(0, newComment);
    _isLoading = false;
    notifyListeners();

    try {
      final body = {'content': content};
      print('Posting main comment: ${jsonEncode(body)}');

      final response = await http.post(
        Uri.parse('$baseurl/posts/$postId/comment'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      print('Main comment response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final json = jsonDecode(response.body);
        final serverComment = Comment.fromJson(json['comment']);
        // Replace the optimistic comment with the server comment
        final index = _comments.indexWhere((c) => c.id == tempId);
        if (index != -1) {
          _comments[index] = serverComment;
          notifyListeners();
        }
        return serverComment;
      } else {
        throw Exception(
          'Failed to post comment: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      // Remove the optimistic comment on failure
      _comments.removeWhere((c) => c.id == tempId);
      notifyListeners();
      rethrow;
    }
  }

  Future<Comment> postReply(String content, String parentId) async {
    if (content.trim().isEmpty) {
      throw Exception('Reply content cannot be empty');
    }

    final token = await StorageService.token;
    if (token == null) {
      throw Exception('No authentication token found');
    }

    // Fetch current user for optimistic update
    final currentUser = await _getCurrentUser();
    final tempId = DateTime.now().millisecondsSinceEpoch.toString();
    final newReply = Comment(
      id: tempId,
      content: content,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      parentId: parentId,
      replies: [],
      user: currentUser,
      userId: currentUser?.id ?? '',
      postId: postId,
    );

    // Find parent comment and add reply optimistically
    bool parentFound = false;
    for (int i = 0; i < _comments.length; i++) {
      if (_comments[i].id == parentId) {
        _comments[i].replies.add(newReply);
        parentFound = true;
        break;
      } else {
        parentFound = _addReplyToNestedComment(
          _comments[i],
          parentId,
          newReply,
        );
        if (parentFound) break;
      }
    }

    if (!parentFound) {
      print('Warning: Parent comment $parentId not found for reply');
    }

    _isLoading = false;
    notifyListeners();

    try {
      final body = {'content': content, 'parentId': parentId};
      print('Posting reply with body: ${jsonEncode(body)}');

      final response = await http.post(
        Uri.parse('$baseurl/posts/$postId/comment'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      print('Reply response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final json = jsonDecode(response.body);
        final serverReply = Comment.fromJson(json['comment']);
        // Replace the optimistic reply with the server reply
        for (int i = 0; i < _comments.length; i++) {
          if (_comments[i].id == parentId) {
            final replyIndex = _comments[i].replies.indexWhere(
              (r) => r.id == tempId,
            );
            if (replyIndex != -1) {
              _comments[i].replies[replyIndex] = serverReply;
              notifyListeners();
              return serverReply;
            }
          } else {
            bool updated = _updateNestedReply(
              _comments[i],
              parentId,
              tempId,
              serverReply,
            );
            if (updated) {
              notifyListeners();
              return serverReply;
            }
          }
        }
        return serverReply;
      } else {
        throw Exception(
          'Failed to post reply: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      // Remove the optimistic reply on failure
      for (int i = 0; i < _comments.length; i++) {
        if (_comments[i].id == parentId) {
          _comments[i].replies.removeWhere((r) => r.id == tempId);
          break;
        } else {
          _removeNestedReply(_comments[i], parentId, tempId);
        }
      }
      notifyListeners();
      rethrow;
    }
  }

  bool _addReplyToNestedComment(
    Comment comment,
    String parentId,
    Comment newReply,
  ) {
    if (comment.id == parentId) {
      comment.replies.add(newReply);
      return true;
    }
    for (var reply in comment.replies) {
      if (_addReplyToNestedComment(reply, parentId, newReply)) {
        return true;
      }
    }
    return false;
  }

  bool _updateNestedReply(
    Comment comment,
    String parentId,
    String tempId,
    Comment serverReply,
  ) {
    if (comment.id == parentId) {
      final replyIndex = comment.replies.indexWhere((r) => r.id == tempId);
      if (replyIndex != -1) {
        comment.replies[replyIndex] = serverReply;
        return true;
      }
    }
    for (var reply in comment.replies) {
      if (_updateNestedReply(reply, parentId, tempId, serverReply)) {
        return true;
      }
    }
    return false;
  }

  bool _removeNestedReply(Comment comment, String parentId, String tempId) {
    if (comment.id == parentId) {
      comment.replies.removeWhere((r) => r.id == tempId);
      return true;
    }
    for (var reply in comment.replies) {
      if (_removeNestedReply(reply, parentId, tempId)) {
        return true;
      }
    }
    return false;
  }

  Future<void> refresh() async {
    await _fetchAndBuildComments();
  }

  String timeAgo(String dateStr) {
    final date = DateTime.parse(dateStr);
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays > 365) {
      return '${(diff.inDays / 365).floor()} years ago';
    } else if (diff.inDays > 30) {
      return '${(diff.inDays / 30).floor()} months ago';
    } else if (diff.inDays > 7) {
      return '${(diff.inDays / 7).floor()} weeks ago';
    } else if (diff.inDays > 1) {
      return '${diff.inDays} days ago';
    } else if (diff.inDays == 1) {
      return 'Yesterday';
    } else if (diff.inHours > 1) {
      return '${diff.inHours} hours ago';
    } else if (diff.inHours == 1) {
      return '1 hour ago';
    } else if (diff.inMinutes > 1) {
      return '${diff.inMinutes} minutes ago';
    } else if (diff.inMinutes == 1) {
      return '1 minute ago';
    } else {
      return 'Just now';
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}
