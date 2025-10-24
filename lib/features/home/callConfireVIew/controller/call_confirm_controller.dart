import 'package:get/get.dart';

class CallConfirmController extends GetxController {
  var selectedGarageName = ''.obs;
  var selectedGaragePhone = ''.obs;

  void setGarageInfo(String name, String phone) {
    selectedGarageName.value = name;
    selectedGaragePhone.value = phone;
  }

  void makeCall() {
    // Implement actual phone call functionality
    print('Calling: ${selectedGaragePhone.value}');

    // You can use url_launcher for actual calling:
    // launchUrl(Uri.parse('tel:${selectedGaragePhone.value}'));

    Get.back(); // Close dialog after calling
  }

  void cancelCall() {
    Get.back(); // Close dialog
  }
}