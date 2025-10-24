import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../views/garage_widgets/bottom_nav_widget.dart';
import '../controllers/help_support_controller.dart';
import '../widgets/chat_message_widget.dart';
import '../widgets/chat_input_widget.dart';

class HelpSupportView extends StatelessWidget {
  final HelpSupportController controller = Get.put(HelpSupportController());
  final RxInt _currentIndex = 3.obs; // Support tab selected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => Text(
              controller.garageName.value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            )),
            Obx(() => Text(
              controller.isOnline.value ? 'Active Now' : 'Offline',
              style: TextStyle(
                fontSize: 12,
                color: controller.isOnline.value ? Colors.green : Colors.grey,
                fontWeight: FontWeight.normal,
              ),
            )),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.phone, color: Colors.black),
            onPressed: () {
              // Handle call action
            },
          ),
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {
              // Handle more options
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Date Header
          Container(
            padding: EdgeInsets.symmetric(vertical: 8),
            color: Colors.grey.shade50,
            child: Center(
              child: Text(
                'Today',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          // Messages List
          Expanded(
            child: Obx(() => ListView.builder(
              padding: EdgeInsets.all(16),
              reverse: false,
              itemCount: controller.messages.length,
              itemBuilder: (context, index) {
                final message = controller.messages[index];
                return ChatMessageWidget(message: message);
              },
            )),
          ),

          // Chat Input
          ChatInputWidget(),
        ],
      ),
      bottomNavigationBar: Obx(() => CarvedBottomNavWidget(
        currentIndex: _currentIndex.value,
        onTap: (index) {
          _currentIndex.value = index;
          _handleBottomNavTap(index);
        },
      )),
    );
  }

  void _handleBottomNavTap(int index) {
    switch (index) {
      case 0: // Service
        Get.offAllNamed('/ac-repair');
        break;
      case 1: // Spare Parts
        Get.offAllNamed('/find-garage');
        break;
      case 2: // Home
        Get.offAllNamed('/');
        break;
      case 3: // Support - Already here
        break;
      case 4: // Profile
      // Navigate to Profile page
        break;
    }
  }
}