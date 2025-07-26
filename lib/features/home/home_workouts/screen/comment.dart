import 'package:flutter/material.dart';

class CommentPage extends StatelessWidget {
  const CommentPage({super.key});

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '2 Comments',
                    style: TextStyle(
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
              ),
              const SizedBox(height: 8),

              // Comments List
              Expanded(
                child: ListView.builder(
                  itemCount: 2,
                  itemBuilder: (context, index) => const CommentCard(),
                ),
              ),

              // New Comment Input
              const CommentInputBox(),
            ],
          ),
        ),
      ),
    );
  }
}

class CommentCard extends StatelessWidget {
  const CommentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green.shade100),
        borderRadius: BorderRadius.circular(12),
        color: Colors.green.shade50.withOpacity(0.1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundImage: AssetImage('assets/images/gymimage.png'),
                radius: 14,
              ),
              const SizedBox(width: 8),
              const Text(
                'JaneFisher',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.verified, color: Colors.blue, size: 12),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'America is a great Country',
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('05-10', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(width: 16),
              const Text('Reply', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const Spacer(),
              Row(
                children: const [
                  Icon(Icons.favorite_border, size: 16, color: Colors.grey),
                  SizedBox(width: 4),
                  Text('12k', style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'View 12 Replies ⌄',
            style: TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class CommentInputBox extends StatefulWidget {
  const CommentInputBox({super.key});

  @override
  State<CommentInputBox> createState() => _CommentInputBoxState();
}

class _CommentInputBoxState extends State<CommentInputBox> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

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

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          backgroundImage: AssetImage('assets/images/gymimage.png'),
          radius: 25,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Add comment',
                      border: InputBorder.none,
                      isCollapsed: true,
                    ),
                  ),
                ),
                // IconButton(
                //   icon: const Icon(Icons.emoji_emotions_outlined, size: 24),
                //   onPressed: () {},
                //   padding: EdgeInsets.zero,
                //   constraints: const BoxConstraints(),
                // ),
                IconButton(
                  icon: Icon(
                    Icons.send,
                    color: _hasText ? const Color(0xFFA4E0B3) : Colors.grey,
                  ),
                  onPressed: _hasText
                      ? () {
                    print("Comment Sent: ${_controller.text}");
                    _controller.clear();
                  }
                      : null,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
