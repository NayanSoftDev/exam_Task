

import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedServiceType = 'Service type...'.obs;
  var searchQuery = ''.obs;
  var currentIndex = 2.obs;

  void updateServiceType(String type) {
    selectedServiceType.value = type;
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void changeBottomNavIndex(int index) {
    currentIndex.value = index;
  }
}