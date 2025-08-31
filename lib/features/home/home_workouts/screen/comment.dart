// lib/features/home/home_workouts/screen/comment.dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/comment_model.dart';

class CommentPage extends StatefulWidget {
  final String postId;

  const CommentPage({super.key, required this.postId});

  @override
  State<CommentPage> createState() => _CommentPageState();
}

class _CommentPageState extends State<CommentPage> {
  late Future<Map<String, dynamic>> _commentsFuture;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _commentsFuture = _fetchComments();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<Map<String, dynamic>> _fetchComments() async {
    final token = await StorageService.token;
    if (token == null) {
      throw Exception('No authentication token found');
    }

    final response = await http.get(
      Uri.parse('$baseurl/posts/${widget.postId}/comments?skip=0&take=50'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load comments: ${response.statusCode}');
    }
  }

  Future<void> _postComment(String content) async {
    final token = await StorageService.token;
    if (token == null) {
      throw Exception('No authentication token found');
    }

    final body = {'content': content};

    final response = await http.post(
      Uri.parse('$baseurl/posts/${widget.postId}/comment'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Failed to post comment: ${response.statusCode}');
    }
  }

  Future<void> _onRefresh() async {
    setState(() {
      _commentsFuture = _fetchComments();
    });
  }

  String _timeAgo(String dateStr) {
    final date = DateTime.parse(dateStr);
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays > 1) {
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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              // Header
              FutureBuilder<Map<String, dynamic>>(
                future: _commentsFuture,
                builder: (context, snapshot) {
                  final total = snapshot.hasData
                      ? snapshot.data!['totalComments'] ?? 0
                      : 0;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$total Comments',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: Color(0xFF71717A),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Color(0xFF09140B)),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 8),

              // Comments List
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: FutureBuilder<Map<String, dynamic>>(
                    future: _commentsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator(
                          color: Color(0xFF17D53A),
                        ));
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (snapshot.hasData &&
                          snapshot.data!['comments'] != null) {
                        final comments =
                            (snapshot.data!['comments'] as List<dynamic>)
                                .map((e) => Comment.fromJson(e))
                                .toList()
                              ..sort(
                                (a, b) => a.createdAt.compareTo(b.createdAt),
                              );
                        if (comments.isEmpty) {
                          return const Center(child: Text('No comments yet'));
                        }
                        return ListView.builder(
                          controller: _scrollController,
                          itemCount: comments.length,
                          itemBuilder: (context, index) => CommentCard(
                            comment: comments[index],
                            timeAgo: _timeAgo,
                            onCommentPosted: _onRefresh,
                            postId: widget.postId,
                          ),
                        );
                      } else {
                        return const Center(
                          child: Text('No comments available'),
                        );
                      }
                    },
                  ),
                ),
              ),

              // New Main Comment Input (only for creating new main comments)
              CommentInputBox(
                onSend: (content) async {
                  await _postComment(content);
                  _onRefresh();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CommentCard extends StatefulWidget {
  final Comment comment;
  final String Function(String) timeAgo;
  final VoidCallback onCommentPosted;
  final String postId;

  const CommentCard({
    super.key,
    required this.comment,
    required this.timeAgo,
    required this.onCommentPosted,
    required this.postId,
  });

  @override
  State<CommentCard> createState() => _CommentCardState();
}

class _CommentCardState extends State<CommentCard> {
  bool _isExpanded = false;
  bool _showReplyInput = false;
  final TextEditingController _replyController = TextEditingController();
  bool _hasReplyText = false;
  bool _isPostingReply = false;

  @override
  void initState() {
    super.initState();
    _replyController.addListener(() {
      setState(() {
        _hasReplyText = _replyController.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _replyController.dispose();
    super.dispose();
  }

  Future<void> _postReply(String content) async {
    setState(() {
      _isPostingReply = true;
    });

    try {
      final token = await StorageService.token;
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final body = {'content': content, 'parent_id': widget.comment.id};

      final response = await http.post(
        Uri.parse('$baseurl/posts/${widget.postId}/comment'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        _replyController.clear();
        setState(() {
          _showReplyInput = false;
          _isExpanded = true; // Auto-expand to show the new reply
        });
        widget.onCommentPosted(); // Refresh the entire comments list
      } else {
        throw Exception('Failed to post reply: ${response.statusCode}');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to post reply: $e')));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPostingReply = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isVerified = widget.comment.user.displayName.startsWith('@');
    final hasReplies = widget.comment.replies.isNotEmpty;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green.shade200),
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main comment header
          Row(
            children: [
              const CircleAvatar(
                backgroundImage: AssetImage('assets/images/gymimage.png'),
                radius: 18,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          widget.comment.user.displayName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                        if (isVerified) ...[
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.verified,
                            color: Colors.blue,
                            size: 14,
                          ),
                        ],
                      ],
                    ),
                    Text(
                      widget.timeAgo(
                        widget.comment.createdAt.toIso8601String(),
                      ),
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Main comment content
          Text(
            widget.comment.content,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
              height: 1.4,
            ),
          ),

          const SizedBox(height: 12),

          // Main comment actions
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _showReplyInput = !_showReplyInput;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.reply, color: Colors.green.shade700, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'Reply',
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (hasReplies) ...[
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: Colors.blue.shade600,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${widget.comment.replies.length} ${widget.comment.replies.length == 1 ? 'reply' : 'replies'}',
                          style: TextStyle(
                            color: Colors.blue.shade700,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),

          // Reply input box (shown when user clicks Reply)
          if (_showReplyInput) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.reply, color: Colors.green.shade600, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        'Replying to ${widget.comment.user.displayName}',
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _showReplyInput = false;
                            _replyController.clear();
                          });
                        },
                        child: Icon(
                          Icons.close,
                          color: Colors.red.shade400,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundImage: AssetImage(
                          'assets/images/gymimage.png',
                        ),
                        radius: 14,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.green.shade200),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _replyController,
                                  decoration: const InputDecoration(
                                    hintText: 'Write your reply...',
                                    border: InputBorder.none,
                                    isCollapsed: true,
                                    hintStyle: TextStyle(fontSize: 13),
                                  ),
                                  maxLines: null,
                                  keyboardType: TextInputType.multiline,
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              const SizedBox(width: 8),
                              if (_isPostingReply)
                                SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.green.shade600,
                                  ),
                                )
                              else
                                GestureDetector(
                                  onTap: _hasReplyText && !_isPostingReply
                                      ? () => _postReply(_replyController.text)
                                      : null,
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: _hasReplyText
                                          ? Colors.green.shade600
                                          : Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: const Icon(
                                      Icons.send,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],

          // Replies section (contained within the main comment box)
          if (hasReplies && _isExpanded) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Replies header
                  Row(
                    children: [
                      Icon(
                        Icons.forum_outlined,
                        color: Colors.blue.shade600,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${widget.comment.replies.length} ${widget.comment.replies.length == 1 ? 'Reply' : 'Replies'}',
                        style: TextStyle(
                          color: Colors.blue.shade700,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // All replies with visual connection
                  ...widget.comment.replies.asMap().entries.map((entry) {
                    final index = entry.key;
                    final reply = entry.value;
                    final isLastReply =
                        index == widget.comment.replies.length - 1;

                    return Container(
                      margin: EdgeInsets.only(bottom: isLastReply ? 0 : 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Connecting line and dot
                          Column(
                            children: [
                              Container(
                                width: 2,
                                height: 8,
                                color: Colors.blue.shade300,
                              ),
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade400,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              if (!isLastReply)
                                Container(
                                  width: 2,
                                  height: 50,
                                  color: Colors.blue.shade300,
                                ),
                            ],
                          ),
                          const SizedBox(width: 12),

                          // Reply content
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.blue.shade200),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Reply user info
                                  Row(
                                    children: [
                                      const CircleAvatar(
                                        backgroundImage: AssetImage(
                                          'assets/images/gymimage.png',
                                        ),
                                        radius: 12,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Text(
                                              reply.user.displayName,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 13,
                                                color: Colors.blue.shade700,
                                              ),
                                            ),
                                            if (reply.user.displayName
                                                .startsWith('@')) ...[
                                              const SizedBox(width: 4),
                                              const Icon(
                                                Icons.verified,
                                                color: Colors.blue,
                                                size: 12,
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.blue.shade100,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          'Reply',
                                          style: TextStyle(
                                            fontSize: 9,
                                            color: Colors.blue.shade700,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),

                                  // Reply content
                                  Text(
                                    reply.content,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.black87,
                                      height: 1.3,
                                    ),
                                  ),
                                  const SizedBox(height: 8),

                                  // Reply timestamp
                                  Text(
                                    widget.timeAgo(
                                      reply.createdAt.toIso8601String(),
                                    ),
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class CommentInputBox extends StatefulWidget {
  final Future<void> Function(String) onSend;

  const CommentInputBox({super.key, required this.onSend});

  @override
  State<CommentInputBox> createState() => _CommentInputBoxState();
}

class _CommentInputBoxState extends State<CommentInputBox> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;
  bool _isPosting = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _hasText = _controller.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleSend() async {
    if (!_hasText || _isPosting) return;

    setState(() {
      _isPosting = true;
    });

    try {
      await widget.onSend(_controller.text);
      _controller.clear();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to post comment: $e')));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPosting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade50,
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundImage: AssetImage('assets/images/gymimage.png'),
            radius: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Add a comment...',
                border: InputBorder.none,
                isCollapsed: true,
                hintStyle: TextStyle(fontSize: 14),
              ),
              maxLines: null,
              keyboardType: TextInputType.multiline,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          const SizedBox(width: 8),
          if (_isPosting)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            GestureDetector(
              onTap: _hasText && !_isPosting ? _handleSend : null,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _hasText
                      ? const Color.fromARGB(255, 66, 158, 89)
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.send, color: Colors.white, size: 16),
              ),
            ),
        ],
      ),
    );
  }
}
