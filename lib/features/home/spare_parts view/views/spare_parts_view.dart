import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../views/garage_widgets/bottom_nav_widget.dart';
import '../controllers/spare_parts_controller.dart';
import '../widgets/category_grid.dart';

import '../widgets/part_card.dart';


class SparePartsView extends StatelessWidget {
  final SparePartsController controller = Get.put(SparePartsController());
  final RxInt _currentIndex = 1.obs; // Spare Parts tab selected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar:AppBar(
        leading: Container(
          margin: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.backgroundColor,

            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Image.asset(
              'assets/icons/car.png',
              width: 15,
              height: 15,
              color: Colors.white,
            ),
            onPressed: () {
              // print('Car icon pressed');
            },
          ),
        ),
        title: Text(
          'SayaraHub',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),

        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          // Notification Icon
          Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Image.asset(
                'assets/icons/notification.png',

              ),
              onPressed: () {
                // // Handle notification press
                // _handleNotificationPress();
              },
            ),
          ),

          // Profile Icon
          Container(
            margin: EdgeInsets.only(right: 8, top: 8, bottom: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Image.asset(
                'assets/icons/woman.png',
              ),
              onPressed: () {
                // // Handle profile press
                // _handleProfilePress();
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            _buildHeaderSection(),

            // Search Section
            _buildSearchSection(),

            // Categories Grid
            CategoryGridWidget(),

            // Sell Parts Banner
            _buildSellPartsBanner(),

            // All Parts Section
            _buildAllPartsSection(),

            // Today's Deals Section
            _buildTodaysDealsSection(),

            SizedBox(height: 80),
          ],
        ),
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

  Widget _buildHeaderSection() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Find Car Services Near You',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Emergency repairs, maintenance & more',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Model Selection
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Icon(Icons.directions_car, color: Colors.grey, size: 20),
                SizedBox(width: 8),
                Obx(() => Text(
                  controller.selectedModel.value,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                )),
                Spacer(),
                Icon(Icons.arrow_drop_down, color: Colors.grey),
              ],
            ),
          ),

          // Category Selection
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Icon(Icons.category, color: Colors.grey, size: 20),
                SizedBox(width: 8),
                Obx(() => Text(
                  controller.selectedCategory.value,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                )),
                Spacer(),
                Icon(Icons.arrow_drop_down, color: Colors.grey),
              ],
            ),
          ),

          // Search Parts Button
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: ElevatedButton(
              onPressed: () {
                // Handle search
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                'Search parts',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSellPartsBanner() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Colors.blueAccent, Colors.blueAccent],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Have Spare Parts to Sell?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'List your car parts in just a few steps and connect with customers directly from the app.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 12),
                GestureDetector(
                  onTap: controller.sellNow,
                  child: Row(
                    children: [
                      Text(
                        'Sell Now',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.sell, color: Colors.white, size: 60),
        ],
      ),
    );
  }

  Widget _buildAllPartsSection() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'All Parts',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: controller.viewAllParts,
                child: Text(
                  'See All',
                  style: TextStyle(
                    color: Colors.blue.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Obx(() => Container(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.allParts.length,
              itemBuilder: (context, index) {
                final part = controller.allParts[index];
                return PartsCardWidget(part: part);
              },
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildTodaysDealsSection() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Today\'s Deals',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: controller.viewAllDeals,
                child: Text(
                  'See All',
                  style: TextStyle(
                    color: Colors.blue.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Obx(() => Container(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.todaysDeals.length,
              itemBuilder: (context, index) {
                final deal = controller.todaysDeals[index];
                return PartsCardWidget(part: deal);
              },
            ),
          )),
        ],
      ),
    );
  }

  void _handleBottomNavTap(int index) {
    switch (index) {
      case 0: // Service
        Get.offAllNamed('/ac-repair');
        break;
      case 1: // Spare Parts - Already here
        break;
      case 2: // Home
        Get.offAllNamed('/');
        break;
      case 3: // Support
        Get.offAllNamed('/help-support');
        break;
      case 4: // Profile
      // Navigate to Profile page
        break;
    }
  }
}