import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Message {
  final String text;
  final String time;
  final bool isUser;
  final bool isDelivered;

  Message({
    required this.text,
    required this.time,
    required this.isUser,
    this.isDelivered = false,
  });
}

class HelpSupportController extends GetxController {
  var messages = <Message>[
    Message(
      text: "Hello!",
      time: "9:24",
      isUser: true,
      isDelivered: true,
    ),
    Message(
      text: "I'd like to service my car (Toyota Camry 2019). Are you available today?",
      time: "9:24",
      isUser: true,
      isDelivered: true,
    ),
    Message(
      text: "Hello! Yes, we have a few slots open this afternoon. Would you like to book an appointment at 3:00 PM?",
      time: "9:34",
      isUser: false,
      isDelivered: true,
    ),
    Message(
      text: "Yes, that works. Do you also offer oil change and inspection?",
      time: "9:39",
      isUser: true,
      isDelivered: true,
    ),
  ].obs;

  var newMessage = ''.obs;
  var garageName = 'AI Majid Auto Service'.obs;
  var isOnline = true.obs;

  // TextEditingController add korun
  TextEditingController textEditingController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Listen to text changes
    textEditingController.addListener(() {
      newMessage.value = textEditingController.text;
    });
  }

  @override
  void onClose() {
    textEditingController.dispose();
    super.onClose();
  }

  void sendMessage() {
    if (newMessage.trim().isEmpty) return;

    // Add user message
    messages.add(Message(
      text: newMessage.value,
      time: _getCurrentTime(),
      isUser: true,
      isDelivered: true,
    ));

    final String userMessage = newMessage.value;

    // Clear the text field immediately
    textEditingController.clear();
    newMessage.value = '';

    // Simulate auto-reply after 2 seconds
    Future.delayed(Duration(seconds: 2), () {
      _addAutoReply(userMessage);
    });
  }

  void _addAutoReply(String userMessage) {
    String reply = _generateReply(userMessage);
    messages.add(Message(
      text: reply,
      time: _getCurrentTime(),
      isUser: false,
      isDelivered: true,
    ));
  }

  String _generateReply(String userMessage) {
    if (userMessage.toLowerCase().contains('oil change') ||
        userMessage.toLowerCase().contains('inspection')) {
      return "Yes, we offer comprehensive oil change and inspection services. Our basic oil change starts at AED 150 and full inspection is AED 200.";
    } else if (userMessage.toLowerCase().contains('price') ||
        userMessage.toLowerCase().contains('cost')) {
      return "Our service prices start from AED 100 depending on the service required. Would you like to know the price for a specific service?";
    } else if (userMessage.toLowerCase().contains('time') ||
        userMessage.toLowerCase().contains('slot')) {
      return "We have available slots today at 3:00 PM, 4:30 PM, and 6:00 PM. Which time works best for you?";
    } else {
      return "Thank you for your message. Our team will assist you with your car service needs. Is there anything specific you'd like to know?";
    }
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    return '${now.hour}:${now.minute.toString().padLeft(2, '0')}';
  }
}