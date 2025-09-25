import 'package:get/get.dart';

class CommentCardController extends GetxController {
  final RxBool _isExpanded = false.obs;
  final RxBool _showReplyInput = false.obs;

  bool get isExpanded => _isExpanded.value;
  bool get showReplyInput => _showReplyInput.value;

  void toggleExpanded() {
    _isExpanded.value = !_isExpanded.value;
  }

  void toggleReplyInput() {
    _showReplyInput.value = !_showReplyInput.value;
  }

  void hideReplyInput() {
    _showReplyInput.value = false;
  }

  void showReplies() {
    _isExpanded.value = true;
  }

  @override
  void onClose() {
    super.onClose();
    print('CommentCardController disposed');
  }
}
