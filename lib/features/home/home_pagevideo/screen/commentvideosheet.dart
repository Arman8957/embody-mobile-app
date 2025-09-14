import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/comment_model.dart';

class CommentVideoBottomSheet extends StatefulWidget {
  final String postId;

  const CommentVideoBottomSheet({super.key, required this.postId});

  @override
  State<CommentVideoBottomSheet> createState() =>
      _CommentVideoBottomSheetState();
}

class _CommentVideoBottomSheetState extends State<CommentVideoBottomSheet> {
  late Future<List<Comment>> _commentsFuture;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _commentInputController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _commentsFuture = _fetchAndBuildComments();
    _commentInputController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _commentInputController.dispose();
    super.dispose();
  }

  Future<List<Comment>> _fetchAndBuildComments() async {
    final token = await StorageService.token;
    if (token == null) {
      throw Exception('No authentication token found');
    }

    final response = await http.get(
      Uri.parse('$baseurl/posts/${widget.postId}/comments?skip=0&take=50'),
      headers: {'Authorization': 'Bearer $token'},
    );

    print(
      'GET comments response: ${response.statusCode} - ${response.body}',
    ); // Debug log

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final commentsData = Welcome.fromJson(json);
      final isNested = commentsData.comments.any((c) => c.replies.isNotEmpty);
      print('Comments are ${isNested ? "nested" : "flat"}'); // Debug log
      if (isNested) {
        // Sort root comments
        commentsData.comments.sort(
          (a, b) => a.createdAt.compareTo(b.createdAt),
        );
        // Sort replies recursively
        void sortReplies(Comment comment) {
          comment.replies.sort((a, b) => a.createdAt.compareTo(b.createdAt));
          for (var reply in comment.replies) {
            sortReplies(reply);
          }
        }

        for (var root in commentsData.comments) {
          sortReplies(root);
        }
        return commentsData.comments;
      } else {
        return _buildCommentTree(commentsData.comments);
      }
    } else {
      throw Exception(
        'Failed to load comments: ${response.statusCode} - ${response.body}',
      );
    }
  }

  List<Comment> _buildCommentTree(List<Comment> allComments) {
    final Map<String, Comment> commentMap = {
      for (var comment in allComments) comment.id: comment,
    };
    final List<Comment> rootComments = [];

    print(
      'All comments for tree building: ${allComments.map((c) => {"id": c.id, "content": c.content, "parentId": c.parentId, "depth": c.depth}).toList()}',
    ); // Debug log

    for (var comment in allComments) {
      comment.replies = []; // Clear replies to rebuild
      comment.depth = 0; // Reset depth
    }

    for (var comment in allComments) {
      if (comment.parentId == null) {
        rootComments.add(comment);
      } else {
        final parent = commentMap[comment.parentId];
        if (parent != null) {
          parent.replies.add(comment);
          // Calculate depth by traversing up the parent chain
          int depth = 1;
          Comment? current = parent;
          while (current != null && current.parentId != null) {
            depth++;
            current = commentMap[current.parentId];
          }
          comment.depth = depth;
        } else {
          print(
            'Warning: No parent found for comment ${comment.id} with parentId ${comment.parentId}',
          );
          comment.depth = 0;
          rootComments.add(comment); // Treat as root if parent is missing
        }
      }
    }

    // Sort replies recursively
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
        "depth": c.depth,
        "replies": c.replies.map((r) => {"id": r.id, "content": r.content, "depth": r.depth}).toList(),
      }).toList()}',
    ); // Debug log

    return rootComments;
  }

  Future<void> _postMainComment(String content) async {
    if (content.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Comment content cannot be empty')),
      );
      return;
    }

    final token = await StorageService.token;
    if (token == null) {
      throw Exception('No authentication token found');
    }

    final body = {'content': content};

    print('Posting main comment: ${jsonEncode(body)}'); // Debug log

    final response = await http.post(
      Uri.parse('$baseurl/posts/${widget.postId}/comment'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );

    print(
      'Main comment response: ${response.statusCode} - ${response.body}',
    ); // Debug log

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception(
        'Failed to post comment: ${response.statusCode} - ${response.body}',
      );
    }
  }

  Future<void> _onRefresh() async {
    setState(() {
      _commentsFuture = _fetchAndBuildComments();
    });
  }

  String _timeAgo(DateTime date) {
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
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: 12,
            left: 12,
            right: 12,
            bottom: MediaQuery.of(context).viewInsets.bottom + 12,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              FutureBuilder<List<Comment>>(
                future: _commentsFuture,
                builder: (context, snapshot) {
                  final total = snapshot.hasData ? snapshot.data!.length : 0;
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

              // Comment list
              SizedBox(
                height: 300,
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: FutureBuilder<List<Comment>>(
                    future: _commentsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF17D53A),
                          ),
                        );
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (snapshot.hasData && snapshot.data != null) {
                        final comments = snapshot.data!;
                        if (comments.isEmpty) {
                          return const Center(child: Text('No comments yet'));
                        }
                        return ListView.builder(
                          controller: _scrollController,
                          itemCount: comments.length,
                          itemBuilder: (context, index) => CommentCard(
                            comment: comments[index],
                            timeAgo: (date) => _timeAgo(DateTime.parse(date)),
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

              const SizedBox(height: 12),

              // Main comment input
              CommentInputBox(
                onSend: (content) async {
                  await _postMainComment(content);
                  _onRefresh();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Comment posted successfully'),
                    ),
                  );
                },
                placeholder: 'Add a comment...',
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

  Future<void> _postReply(String content) async {
    if (content.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reply content cannot be empty')),
      );
      return;
    }

    try {
      final token = await StorageService.token;
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final body = {'content': content, 'parentId': widget.comment.id};

      print('Posting reply with body: ${jsonEncode(body)}'); // Debug log

      final response = await http.post(
        Uri.parse('$baseurl/posts/${widget.postId}/comment'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      print(
        'Reply response: ${response.statusCode} - ${response.body}',
      ); // Debug log

      if (response.statusCode != 201 && response.statusCode != 200) {
        throw Exception(
          'Failed to post reply: ${response.statusCode} - ${response.body}',
        );
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reply posted successfully')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to post reply: $e')));
      }
    } finally {
      if (mounted) {
        widget.onCommentPosted();
        setState(() {
          _showReplyInput = false;
          _isExpanded = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasReplies = widget.comment.replies.isNotEmpty;
    final isVerified =
        widget.comment.user?.displayName.startsWith('@') ?? false;
    final isReply = widget.comment.parentId != null;

    return Padding(
      padding: EdgeInsets.only(
        left: isReply ? 24.0 * widget.comment.depth : 0,
        top: 8,
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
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
            // Comment header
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
                            widget.comment.user?.displayName ?? 'Unknown',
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

            // Comment content
            Text(
              widget.comment.content,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),

            // Comment actions (Reply button only for main comments)
            Row(
              children: [
                if (!isReply) ...[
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
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.green.shade200),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.reply,
                            color: Colors.green.shade700,
                            size: 14,
                          ),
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
                ],
                if (hasReplies) ...[
                  if (!isReply) const SizedBox(width: 12),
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
                        borderRadius: BorderRadius.circular(16),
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

            // Reply input box (only for main comments)
            if (_showReplyInput && !isReply)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: CommentInputBox(
                  onSend: (content) async {
                    await _postReply(content);
                  },
                  placeholder:
                      'Replying to ${widget.comment.user?.displayName ?? 'Unknown'}',
                  isReply: true,
                ),
              ),

            // Replies section (recursive)
            if (_isExpanded && hasReplies)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Column(
                  children: widget.comment.replies.map((reply) {
                    return CommentCard(
                      comment: reply,
                      timeAgo: widget.timeAgo,
                      onCommentPosted: widget.onCommentPosted,
                      postId: widget.postId,
                    );
                  }).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class CommentInputBox extends StatefulWidget {
  final Future<void> Function(String) onSend;
  final String placeholder;
  final bool isReply;

  const CommentInputBox({
    super.key,
    required this.onSend,
    required this.placeholder,
    this.isReply = false,
  });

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
        ).showSnackBar(SnackBar(content: Text('Failed to post: $e')));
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
      margin: widget.isReply ? null : const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        color: widget.isReply ? Colors.green.shade50 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: widget.isReply ? Colors.green.shade100 : Colors.grey.shade300,
        ),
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
              decoration: InputDecoration(
                hintText: widget.placeholder,
                border: InputBorder.none,
                isCollapsed: true,
                hintStyle: const TextStyle(fontSize: 14),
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
