import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/api/services/base_api_service.dart';
import '../../core/api/services/chat_api_service.dart';
import '../../services/preferences_service.dart';

class ChatMessage {
  ChatMessage(this.text, {required this.fromUser});
  final String text;
  final bool fromUser;
}

class ChatController extends GetxController {
  final ChatApiService _api = ChatApiService();
  final PreferencesService _prefs = Get.find<PreferencesService>();

  final RxList<ChatMessage> messages = <ChatMessage>[].obs;
  final RxBool sending = false.obs;
  final TextEditingController input = TextEditingController();
  final ScrollController scroll = ScrollController();

  Future<void> send() async {
    final question = input.text.trim();
    if (question.isEmpty || sending.value) return;
    input.clear();
    messages.add(ChatMessage(question, fromUser: true));
    sending.value = true;
    _scrollDown();
    try {
      final answer = await _api.ask(_prefs.provinceId ?? 'kampong-cham', _prefs.crop, question);
      messages.add(ChatMessage(answer, fromUser: false));
    } on ApiException catch (e) {
      messages.add(ChatMessage(e.message, fromUser: false));
    } finally {
      sending.value = false;
      _scrollDown();
    }
  }

  void _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scroll.hasClients) {
        scroll.animateTo(scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
  }

  @override
  void onClose() {
    input.dispose();
    scroll.dispose();
    super.onClose();
  }
}
