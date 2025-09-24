import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/home/home_workouts/controller/comment_card_controller.dart';
import 'package:michaelcurranmc/features/home/home_workouts/controller/comment_controller.dart';
import 'package:michaelcurranmc/features/home/home_workouts/controller/comment_input_controller.dart';
import 'package:provider/provider.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/comment_model.dart';
import 'package:shimmer/shimmer.dart';

class CommentPage extends StatefulWidget {
  final String postId;

  const CommentPage({super.key, required this.postId});

  @override
  _CommentPageState createState() => _CommentPageState();
}

class _CommentPageState extends State<CommentPage> {
  @override
  void initState() {
    super.initState();
    print('CommentPage initState for postId: ${widget.postId}');
  }

  @override
  void dispose() {
    print('CommentPage disposed for postId: ${widget.postId}');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CommentController(postId: widget.postId),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                // Header
                Consumer<CommentController>(
                  builder: (context, controller, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${controller.totalComments} Comments',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: Color(0xFF71717A),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: Color(0xFF09140B),
                          ),
                          onPressed: () {
                            print(
                              'Close button pressed for postId: ${widget.postId}',
                            );
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 8),

                // Comments List
                Expanded(
                  child: Consumer<CommentController>(
                    builder: (context, controller, child) {
                      return RefreshIndicator(
                        onRefresh: () async {
                          if (!controller.isLoading) {
                            await controller.refresh();
                          }
                        },
                        child: _buildCommentsList(controller),
                      );
                    },
                  ),
                ),

                // Main Comment Input
                Consumer<CommentController>(
                  builder: (context, commentController, child) {
                    return ChangeNotifierProvider(
                      create: (_) => CommentInputController(),
                      child: Consumer<CommentInputController>(
                        builder: (context, inputController, child) {
                          return CommentInputBox(
                            controller: inputController,
                            onSend: (content) async {
                              if (!mounted) return;
                              try {
                                await commentController.postMainComment(
                                  content,
                                );
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Comment posted successfully',
                                      ),
                                    ),
                                  );
                                }
                              } catch (e) {
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Failed to post: $e'),
                                    ),
                                  );
                                }
                              }
                            },
                            placeholder: 'Add a comment...',
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCommentsList(CommentController controller) {
    if (controller.isLoading) {
      return _shimmerCommentList();
    } else if (controller.error != null) {
      return Center(child: Text('Error: ${controller.error}'));
    } else if (controller.comments.isEmpty) {
      return const Center(child: Text('No comments yet'));
    } else {
      return ListView.builder(
        itemCount: controller.comments.length,
        itemBuilder: (context, index) => ChangeNotifierProvider(
          create: (_) => CommentCardController(),
          child: CommentCard(
            comment: controller.comments[index],
            timeAgo: controller.timeAgo,
            onCommentPosted: () async {
              if (!controller.isLoading) {
                await controller.refresh();
              }
            },
            postId: controller.postId,
          ),
        ),
      );
    }
  }

  Widget _shimmerCommentList() {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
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
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 100,
                            height: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 4),
                          Container(width: 50, height: 12, color: Colors.white),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    height: 15,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 4),
                  Container(width: 200, height: 15, color: Colors.white),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(width: 60, height: 28, color: Colors.white),
                      const SizedBox(width: 12),
                      Container(width: 80, height: 28, color: Colors.white),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class CommentCard extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final hasReplies = comment.replies.isNotEmpty;
    final isVerified = comment.user?.displayName.startsWith('@') ?? false;
    final isReply = comment.parentId != null;

    return Consumer<CommentCardController>(
      builder: (context, cardController, child) {
        return Padding(
          padding: EdgeInsets.only(left: isReply ? 24 : 0, top: 8),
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
                                comment.user?.displayName ?? 'Unknown',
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
                            timeAgo(comment.createdAt.toIso8601String()),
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
                  comment.content,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),

                // Comment actions
                Row(
                  children: [
                    if (!isReply) ...[
                      GestureDetector(
                        onTap: cardController.toggleReplyInput,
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
                        onTap: cardController.toggleExpanded,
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
                                cardController.isExpanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: Colors.blue.shade600,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${comment.replies.length} ${comment.replies.length == 1 ? 'reply' : 'replies'}',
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

                // Reply input box
                if (cardController.showReplyInput && !isReply)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: ChangeNotifierProvider(
                      create: (_) => CommentInputController(),
                      child: Consumer<CommentInputController>(
                        builder: (context, inputController, child) {
                          return CommentInputBox(
                            controller: inputController,
                            onSend: (content) async {
                              if (!context.mounted) return;
                              try {
                                await Provider.of<CommentController>(
                                  context,
                                  listen: false,
                                ).postReply(content, comment.id);
                                cardController.hideReplyInput();
                                cardController.showReplies();
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Reply posted successfully',
                                      ),
                                    ),
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Failed to post reply: $e'),
                                    ),
                                  );
                                }
                              }
                            },
                            placeholder:
                                'Replying to ${comment.user?.displayName ?? 'Unknown'}',
                            isReply: true,
                          );
                        },
                      ),
                    ),
                  ),

                // Replies section
                if (cardController.isExpanded && hasReplies)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Column(
                      children: comment.replies.map((reply) {
                        return ChangeNotifierProvider(
                          create: (_) => CommentCardController(),
                          child: CommentCard(
                            comment: reply,
                            timeAgo: timeAgo,
                            onCommentPosted: onCommentPosted,
                            postId: postId,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CommentInputBox extends StatelessWidget {
  final CommentInputController controller;
  final Future<void> Function(String) onSend;
  final String placeholder;
  final bool isReply;

  const CommentInputBox({
    super.key,
    required this.controller,
    required this.onSend,
    required this.placeholder,
    this.isReply = false,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CommentInputController>(
      builder: (context, controller, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          margin: isReply ? null : const EdgeInsets.only(top: 8),
          decoration: BoxDecoration(
            color: isReply ? Colors.green.shade50 : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isReply ? Colors.green.shade100 : Colors.grey.shade300,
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
                  controller: controller.textController,
                  decoration: InputDecoration(
                    hintText: placeholder,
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
              if (controller.isPosting)
                SizedBox(
                  width: 20,
                  height: 20,
                  child: Shimmer.fromColors(
                    baseColor: Colors.green[300]!,
                    highlightColor: Colors.lightGreenAccent[100]!,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              else
                GestureDetector(
                  onTap: controller.hasText && !controller.isPosting
                      ? () async {
                          if (!context.mounted) return;
                          try {
                            await controller.sendComment(onSend);
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Failed to post: $e')),
                              );
                            }
                          }
                        }
                      : null,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: controller.hasText
                          ? const Color.fromARGB(255, 66, 158, 89)
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.send,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

