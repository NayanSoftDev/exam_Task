import 'package:care_services_center/features/home/services%20views/views/services_widgets/garage_header.dart';
import 'package:care_services_center/features/home/services%20views/views/services_widgets/garage_overview_widget.dart';
import 'package:care_services_center/features/home/services%20views/views/services_widgets/location_map_widget.dart';
import 'package:care_services_center/features/home/services%20views/views/services_widgets/operating_hours_widget.dart';
import 'package:care_services_center/features/home/services%20views/views/services_widgets/services_grid_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../views/garage_widgets/bottom_nav_widget.dart';
import '../services_controller/service_booking_controller.dart';

class ServiceBookingView extends GetView<ServiceBookingController> {
  ServiceBookingView({super.key});

  @override
  final ServiceBookingController controller = Get.put(ServiceBookingController());
  final RxInt _currentIndex = 0.obs; // Service tab selected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Service Booking',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            width: 20,
            height: 20,
            child: Image.asset(
              'assets/icons/direction left.png',
              fit: BoxFit.contain,
              color: Colors.black,
            ),
          ),
          onPressed: () => Get.back(),
        ),

      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Garage Header
            GarageHeader(controller: controller),

            const SizedBox(height: 24),

            // Garage Overview
            GarageOverview(controller: controller),

            const SizedBox(height: 24),

            // Services Offered
            _buildServicesSection(),

            const SizedBox(height: 24),

            // Operating Hours
            OperatingHours(controller: controller),

            const SizedBox(height: 24),

            // Location & Map
            LocationMap(controller: controller),

            const SizedBox(height: 24),

            // Action Buttons
            _buildActionButtons(),

            const SizedBox(height: 80), // Space for bottom navigation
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

  Widget _buildServicesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Services Offered',
          style: AppTheme.headline2.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        ServicesGrid(controller: controller),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        // Write Review Button
        Container(
          width: double.infinity,
          height: 50,
          margin: EdgeInsets.only(bottom: 12),
          child: ElevatedButton(
            onPressed: controller.writeReview,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.edit,
                  color: Colors.white,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  'Write review',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Book Service Button

      ],
    );
  }

  void _handleBottomNavTap(int index) {
    switch (index) {
      case 0: // Service - Already here
        break;
      case 1: // Spare Parts
        Get.offAllNamed('/spare-parts');
        break;
      case 2: // Home
        Get.offAllNamed('/');
        break;
      case 3: // Support
        Get.offAllNamed('/help-support');
        break;
      case 4: // Profile
      // Navigate to Profile page
        Get.offAllNamed('/profile');
        break;
    }
  }
}