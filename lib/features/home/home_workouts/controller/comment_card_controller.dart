import 'package:flutter/material.dart';

class CommentCardController extends ChangeNotifier {
  bool _isExpanded = false;
  bool _showReplyInput = false;

  bool get isExpanded => _isExpanded;
  bool get showReplyInput => _showReplyInput;

  void toggleExpanded() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  void toggleReplyInput() {
    _showReplyInput = !_showReplyInput;
    notifyListeners();
  }

  void hideReplyInput() {
    _showReplyInput = false;
    notifyListeners();
  }

  void showReplies() {
    _isExpanded = true;
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
