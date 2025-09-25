import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommentInputController extends GetxController {
  final TextEditingController textController = TextEditingController();
  final RxBool _hasText = false.obs;
  final RxBool _isPosting = false.obs;

  CommentInputController() {
    textController.addListener(_onTextChanged);
  }

  bool get hasText => _hasText.value;
  bool get isPosting => _isPosting.value;

  void _onTextChanged() {
    final newHasText = textController.text.trim().isNotEmpty;
    if (_hasText.value != newHasText) {
      _hasText.value = newHasText;
    }
  }

  Future<void> sendComment(Future<void> Function(String) onSend) async {
    if (!_hasText.value || _isPosting.value) return;

    _isPosting.value = true;

    try {
      await onSend(textController.text);
      textController.clear();
    } catch (e) {
      rethrow;
    } finally {
      _isPosting.value = false;
    }
  }

  void clear() {
    textController.clear();
    _hasText.value = false;
    _isPosting.value = false;
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
    print('CommentInputController disposed');
  }
}
