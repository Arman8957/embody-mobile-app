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
  User? currentUser;
  bool _isDisposed = false;

  CommentController({required this.postId}) {
    _init();
  }

  Future<void> _init() async {
    try {
      await _fetchCurrentUser();
      if (currentUser == null) {
        print('Warning: Failed to fetch current user, using fallback');
        currentUser = User(id: '', displayName: 'User');
      }
      print('Initialized with current user: ${currentUser!.displayName}');
    } catch (e) {
      print('Failed to initialize user: $e');
      currentUser = User(id: '', displayName: 'User');
    }
    await _fetchAndBuildComments();
  }

  List<Comment> get comments => _comments;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get totalComments => _comments.length;

  Future<void> _fetchAndBuildComments() async {
    try {
      _isLoading = true;
      _error = null;
      if (!_isDisposed) notifyListeners();

      final token = await StorageService.token;
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http
          .get(
            Uri.parse('$baseurl/posts/$postId/comments?skip=0&take=50'),
            headers: {'Authorization': 'Bearer $token'},
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception('Request timed out');
            },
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
        if (!_isDisposed) notifyListeners();
      } else {
        throw Exception(
          'Failed to load comments: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      if (!_isDisposed) notifyListeners();
    }
  }

  List<Comment> _buildCommentTree(List<Comment> allComments) {
    final Map<String, Comment> commentMap = {
      for (var comment in allComments) comment.id: comment,
    };
    final List<Comment> rootComments = [];

    print(
      'All comments for tree building: ${allComments.map((c) => {"id": c.id, "content": c.content, "parentId": c.parentId, "user": c.user?.displayName}).toList()}',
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
        "user": c.user?.displayName,
        "replies": c.replies.map((r) => {"id": r.id, "content": r.content, "user": r.user?.displayName}).toList(),
      }).toList()}',
    );

    return rootComments;
  }

  Future<User?> _fetchCurrentUser() async {
    final token = await StorageService.token;
    if (token == null) {
      print('No authentication token found for fetching user');
      return null;
    }

    final endpoints = [
      '$baseurl/user/profile',
      '$baseurl/users/me',
      '$baseurl/auth/me',
      '$baseurl/profile',
    ];

    for (var endpoint in endpoints) {
      try {
        final response = await http
            .get(
              Uri.parse(endpoint),
              headers: {'Authorization': 'Bearer $token'},
            )
            .timeout(
              const Duration(seconds: 5),
              onTimeout: () {
                throw Exception('Request timed out');
              },
            );

        print(
          'Fetch user ($endpoint) response: ${response.statusCode} - ${response.body}',
        );

        if (response.statusCode == 200) {
          final json = jsonDecode(response.body);
          final user = User.fromJson(json);
          print('Fetched current user from $endpoint: ${user.displayName}');
          return user;
        }
      } catch (e) {
        print('Error fetching user from $endpoint: $e');
      }
    }

    print('Failed to fetch user from all endpoints');
    return null;
  }

  Future<User?> _fetchUserById(String userId) async {
    final token = await StorageService.token;
    if (token == null) {
      print('No authentication token found for fetching user by ID');
      return null;
    }

    try {
      final response = await http
          .get(
            Uri.parse('$baseurl/users/$userId'),
            headers: {'Authorization': 'Bearer $token'},
          )
          .timeout(
            const Duration(seconds: 5),
            onTimeout: () {
              throw Exception('Request timed out');
            },
          );

      print(
        'Fetch user by ID (/users/$userId) response: ${response.statusCode} - ${response.body}',
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final user = User.fromJson(json);
        print('Fetched user by ID: ${user.displayName}');
        return user;
      }
    } catch (e) {
      print('Error fetching user by ID /users/$userId: $e');
    }

    return null;
  }

  Future<User> _getFallbackUser(String userId) async {
    print('Using fallback user with ID: $userId');
    final displayName = userId.isNotEmpty
        ? 'User-${userId.substring(0, userId.length > 8 ? 8 : userId.length)}'
        : 'User';
    return User(id: userId, displayName: displayName);
  }

  Future<Comment> postMainComment(String content) async {
    if (content.trim().isEmpty) {
      throw Exception('Comment content cannot be empty');
    }

    final token = await StorageService.token;
    if (token == null) {
      throw Exception('No authentication token found');
    }

    if (currentUser == null) {
      await _fetchCurrentUser();
      if (currentUser == null) {
        currentUser = await _getFallbackUser('unknown');
      }
    }

    print('Creating optimistic comment with user: ${currentUser!.displayName}');

    final tempId = DateTime.now().millisecondsSinceEpoch.toString();
    final newComment = Comment(
      id: tempId,
      content: content,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      parentId: null,
      replies: [],
      user: currentUser!,
      userId: currentUser!.id,
      postId: postId,
      depth: 0,
      liked: false,
      likeCount: 0,
    );

    _comments.insert(0, newComment);
    _isLoading = false;
    if (!_isDisposed) notifyListeners();

    try {
      final body = {'content': content};
      print('Posting main comment: ${jsonEncode(body)}');

      final response = await http
          .post(
            Uri.parse('$baseurl/posts/$postId/comment'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode(body),
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception('Request timed out');
            },
          );

      print('Main comment response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final json = jsonDecode(response.body);
        var serverComment = Comment.fromJson(json['comment']);
        if ((currentUser!.id.isEmpty ||
                currentUser!.displayName.startsWith('User-')) &&
            serverComment.userId.isNotEmpty) {
          final fetchedUser = await _fetchUserById(serverComment.userId);
          currentUser =
              fetchedUser ?? await _getFallbackUser(serverComment.userId);
        }
        if (serverComment.user == null ||
            serverComment.user!.displayName.isEmpty) {
          print(
            'Server comment missing user data, using cached user: ${currentUser!.displayName}',
          );
          serverComment = serverComment.copyWith(
            user: currentUser!,
            userId: currentUser!.id.isEmpty
                ? serverComment.userId
                : currentUser!.id,
          );
        } else if (serverComment.user!.id == serverComment.userId) {
          print(
            'Updating cached user with server data: ${serverComment.user!.displayName}',
          );
          currentUser = serverComment.user;
        }
        final index = _comments.indexWhere((c) => c.id == tempId);
        if (index != -1) {
          _comments[index] = serverComment;
          print(
            'Replaced optimistic comment with server comment: ${serverComment.user!.displayName}',
          );
          if (!_isDisposed) notifyListeners();
        }
        return serverComment;
      } else {
        throw Exception(
          'Failed to post comment: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      _comments.removeWhere((c) => c.id == tempId);
      if (!_isDisposed) notifyListeners();
      print('Failed to post comment: $e');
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

    if (currentUser == null) {
      await _fetchCurrentUser();
      if (currentUser == null) {
        currentUser = await _getFallbackUser('unknown');
      }
    }

    print('Creating optimistic reply with user: ${currentUser!.displayName}');

    final tempId = DateTime.now().millisecondsSinceEpoch.toString();
    final newReply = Comment(
      id: tempId,
      content: content,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      parentId: parentId,
      replies: [],
      user: currentUser!,
      userId: currentUser!.id,
      postId: postId,
      depth: _getParentDepth(parentId) + 1,
      liked: false,
      likeCount: 0,
    );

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
    if (!_isDisposed) notifyListeners();

    try {
      final body = {'content': content, 'parentId': parentId};
      print('Posting reply with body: ${jsonEncode(body)}');

      final response = await http
          .post(
            Uri.parse('$baseurl/posts/$postId/comment'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode(body),
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception('Request timed out');
            },
          );

      print('Reply response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final json = jsonDecode(response.body);
        var serverReply = Comment.fromJson(json['comment']);
        if ((currentUser!.id.isEmpty ||
                currentUser!.displayName.startsWith('User-')) &&
            serverReply.userId.isNotEmpty) {
          final fetchedUser = await _fetchUserById(serverReply.userId);
          currentUser =
              fetchedUser ?? await _getFallbackUser(serverReply.userId);
        }
        if (serverReply.user == null || serverReply.user!.displayName.isEmpty) {
          print(
            'Server reply missing user data, using cached user: ${currentUser!.displayName}',
          );
          serverReply = serverReply.copyWith(
            user: currentUser!,
            userId: currentUser!.id.isEmpty
                ? serverReply.userId
                : currentUser!.id,
          );
        } else if (serverReply.user!.id == serverReply.userId) {
          print(
            'Updating cached user with server data: ${serverReply.user!.displayName}',
          );
          currentUser = serverReply.user;
        }
        for (int i = 0; i < _comments.length; i++) {
          if (_comments[i].id == parentId) {
            final replyIndex = _comments[i].replies.indexWhere(
              (r) => r.id == tempId,
            );
            if (replyIndex != -1) {
              _comments[i].replies[replyIndex] = serverReply;
              print(
                'Replaced optimistic reply with server reply: ${serverReply.user!.displayName}',
              );
              if (!_isDisposed) notifyListeners();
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
              print(
                'Replaced nested reply with server reply: ${serverReply.user!.displayName}',
              );
              if (!_isDisposed) notifyListeners();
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
      for (int i = 0; i < _comments.length; i++) {
        if (_comments[i].id == parentId) {
          _comments[i].replies.removeWhere((r) => r.id == tempId);
          break;
        } else {
          _removeNestedReply(_comments[i], parentId, tempId);
        }
      }
      if (!_isDisposed) notifyListeners();
      print('Failed to post reply: $e');
      rethrow;
    }
  }

  int _getParentDepth(String parentId) {
    int findDepth(Comment comment, String targetId, int currentDepth) {
      if (comment.id == targetId) {
        return currentDepth;
      }
      for (var reply in comment.replies) {
        final depth = findDepth(reply, targetId, currentDepth + 1);
        if (depth != -1) return depth;
      }
      return -1;
    }

    for (var comment in _comments) {
      final depth = findDepth(comment, parentId, 0);
      if (depth != -1) return depth;
    }
    return 0;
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
    _isDisposed = true;
    super.dispose();
    print('CommentController disposed for postId: $postId');
  }
}
