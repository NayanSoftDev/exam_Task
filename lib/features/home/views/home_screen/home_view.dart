import 'package:care_services_center/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../acView/views/ac_repair_view.dart';
import '../../garage_view/widgets/search_widget.dart';
import '../../spare_parts view/views/spare_parts_view.dart';
import '../garageController/garage_controller.dart';
import '../garage_widgets/bottom_nav_widget.dart';
import '../garage_widgets/garage_card_widget.dart';
import '../garage_widgets/service_grid_widget.dart';
import 'home controller/home_controllers.dart';
import '../../customerSupportView/view/help_support_view.dart';

import '../../services views/views/service_view_screen.dart';

class HomeView extends StatelessWidget {
  final HomeController homeController = Get.put(HomeController());
  final GarageController garageController = Get.put(GarageController());
  final RxInt _currentIndex = 2.obs; // Home selected by default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: _currentIndex.value == 2 ? _buildHomeAppBar() : null, // Only show appbar for home
      body: _buildCurrentPage(),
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
        Get.offAll(() => ServiceBookingView(), arguments: _currentIndex.value);
        break;
      case 1: // Spare Parts
        Get.offAll(() => SparePartsView(), arguments: _currentIndex.value);
        break;
      case 2: // Home - Already here
        break;
      case 3: // Support
        Get.offAll(() => HelpSupportView(), arguments: _currentIndex.value);
        break;
      case 4: // Profile
        _buildProfilePage();
        break;
    }
  }



  AppBar _buildHomeAppBar() {
    return AppBar(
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
    );
  }


  Widget _buildCurrentPage() {
    switch (_currentIndex.value) {
      case 0:
        return ServiceBookingView();
      case 1:
        return SparePartsView();
      case 2:
        return _buildHomePage();
      case 3:
        return HelpSupportView();
      case 4:
        return _buildProfilePage();
      default:
        return _buildHomePage();
    }
  }

  Widget _buildHomePage() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.FindCarBackround,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Text Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Find Car Services Near You',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFFFFF),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Emergency repairs, maintenance & more',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                // Search Widget
                SearchWidget(),

                SizedBox(height: 10),

                // Horizontal Assets Image
                Container(
                  height: 82, // Adjust height as needed
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Image.asset(

                    'assets/images/div.png', // আপনার image path দিন
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade300,
                        child: Center(
                          child: Text(
                            'Image not found',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 16),

          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Colors.red.shade800, Colors.red.shade600],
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
                        'Emergency Service\n24/7 Available',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    // Navigate to AC Repair View when Search Now is clicked
                    Get.to(() => ACRepairView());
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Search Now',
                      style: TextStyle(
                        color: Colors.red.shade800,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),


          ServiceGridWidget(),


          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Top Rated Garages',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Get.toNamed('/garage-list');
                  },
                  child: Text(
                    'View All',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Garage List
          Obx(() => Column(
            children: garageController.garages
                .map((garage) => GarageCardWidget(garage: garage))
                .toList(),
          )),

          SizedBox(height: 80),
        ],
      ),
    );
  }



  Widget _buildProfilePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'Profile Page',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'This is the profile page',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}