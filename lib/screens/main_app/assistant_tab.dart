import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controllers/main_app/chat_controller.dart';

class AssistantTab extends StatelessWidget {
  const AssistantTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ChatController>();
    return Column(children: [
      Expanded(
        child: Obx(() => ListView.builder(
              controller: c.scroll,
              padding: const EdgeInsets.all(16),
              itemCount: c.messages.length + (c.sending.value ? 1 : 0),
              itemBuilder: (_, i) {
                if (i >= c.messages.length) return _Bubble(text: 'thinking'.tr, fromUser: false);
                final m = c.messages[i];
                return _Bubble(text: m.text, fromUser: m.fromUser);
              },
            )),
      ),
      Padding(
        padding: const EdgeInsets.all(12),
        child: Row(children: [
          Expanded(
            child: TextField(
              controller: c.input,
              onSubmitted: (_) => c.send(),
              maxLength: 500,
              decoration: InputDecoration(
                hintText: 'ask_hint'.tr,
                counterText: '',
                filled: true,
                fillColor: AppColors.soft,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(horizontal: 18),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(onPressed: c.send, icon: const Icon(Icons.send)),
        ]),
      ),
    ]);
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.text, required this.fromUser});
  final String text;
  final bool fromUser;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: fromUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 300),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: fromUser ? AppColors.deep : AppColors.soft,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(text, style: TextStyle(color: fromUser ? Colors.white : AppColors.ink)),
      ),
    );
  }
}
