import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/help_support_controller.dart';

class ChatInputWidget extends StatelessWidget {
  final HelpSupportController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Row(
        children: [
          // Attachment button
          IconButton(
            icon: Icon(Icons.attach_file, color: Colors.grey.shade600),
            onPressed: () {},
          ),

          // Message input field
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: controller.textEditingController, // Use controller
                decoration: InputDecoration(
                  hintText: 'Type your message',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey.shade600),
                ),
                maxLines: null,
                onSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    controller.sendMessage();
                  }
                },
              ),
            ),
          ),

          // Send button
          Obx(() => IconButton(
            icon: Icon(
              Icons.send,
              color: controller.newMessage.trim().isEmpty
                  ? Colors.grey.shade400
                  : Colors.blue.shade600,
            ),
            onPressed: controller.newMessage.trim().isEmpty
                ? null
                : controller.sendMessage,
          )),
        ],
      ),
    );
  }
}