import 'package:flutter/material.dart';

class CommentInputController extends ChangeNotifier {
  final TextEditingController textController = TextEditingController();
  bool _hasText = false;
  bool _isPosting = false;

  CommentInputController() {
    textController.addListener(_onTextChanged);
  }

  bool get hasText => _hasText;
  bool get isPosting => _isPosting;

  void _onTextChanged() {
    final newHasText = textController.text.trim().isNotEmpty;
    if (_hasText != newHasText) {
      _hasText = newHasText;
      notifyListeners();
    }
  }

  Future<void> sendComment(Future<void> Function(String) onSend) async {
    if (!_hasText || _isPosting) return;

    _isPosting = true;
    notifyListeners();

    try {
      await onSend(textController.text);
      textController.clear();
    } catch (e) {
      rethrow;
    } finally {
      _isPosting = false;
      notifyListeners();
    }
  }

  void clear() {
    textController.clear();
    _hasText = false;
    _isPosting = false;
    notifyListeners();
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }
}
