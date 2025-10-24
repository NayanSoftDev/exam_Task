import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../customerSupportView/view/help_support_view.dart';
import '../../spare_parts view/views/spare_parts_view.dart';
import '../../views/garage_widgets/bottom_nav_widget.dart';
import '../../views/home_screen/home_view.dart';
import '../acRepairController/ac_repair_controller.dart';
import '../acRepairWidget/garage_card_ac_widget.dart';


class ACRepairView extends StatelessWidget {
  final ACRepairController controller = Get.put(ACRepairController());
  final RxInt _currentIndex = 0.obs; // Service tab selected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          'Find Service',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          _buildSearchSection(),

          // Nearby Garages Header
          _buildNearbyHeader(),

          // Garage List
          _buildGarageList(),
        ],
      ),
      bottomNavigationBar: Obx(() => CarvedBottomNavWidget(
        currentIndex: _currentIndex.value,
        onTap: (index) {
          _currentIndex.value = index;
          // Handle navigation to other tabs
          _handleBottomNavTap(index);
        },
      )),
    );
  }



  void _handleBottomNavTap(int index) {
    switch (index) {
      case 0: // Service - Already here
        break;
      case 1: // Spare Parts
        Get.offAll(() => SparePartsView());
        break;
      case 2: // Home
        Get.offAll(() => HomeView());
        break;
      case 3: // Support
        Get.offAll(() => HelpSupportView());
        break;
      case 4: // Profile
      // Navigate to Profile page
        break;
    }
  }

  Widget _buildSearchSection() {
    return Container(
      margin: EdgeInsets.all(16),
      child: Row(
        children: [
          // Search Bar - Takes 70% width
          Expanded(
            flex: 4,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey.shade600),
                  SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Enter your Location',
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: Colors.grey.shade600),
                      ),
                      onChanged: controller.updateSearchQuery,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(width: 12), // Space between search bar and button

          // Button - Takes 30% width
          Expanded(
            flex: 3,
            child: Container(
              height: 52, // Same height as search bar
              child: ElevatedButton(
                onPressed: () {
                  // _showGarageFilterMenu(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Garages',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_drop_down, size: 18),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildNearbyHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Nearby garages',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextButton(
            onPressed: () {
              // Handle view all action
              // _handleViewAll();
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.blue.shade600,
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            ),
            child: Text(
              'View all',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGarageList() {
    return Expanded(
      child: Obx(() => ListView.builder(
        padding: EdgeInsets.only(bottom: 16),
        itemCount: controller.garages.length,
        itemBuilder: (context, index) {
          final garage = controller.garages[index];
          return GarageCardACWidget(garage: garage);
        },
      )),
    );
  }

}