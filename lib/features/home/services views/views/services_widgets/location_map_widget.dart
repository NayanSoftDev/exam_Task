import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/theme/app_theme.dart' show AppTheme;
import '../../services_controller/service_booking_controller.dart';

class LocationMap extends StatelessWidget {
  final ServiceBookingController controller;

  const LocationMap({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final garage = controller.garage.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Location & Map',
            style: AppTheme.headline2.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              // Location icon and address
              Expanded(
                child: Row(
                  children: [

                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        garage.location,
                        style: AppTheme.bodyText2,
                      ),
                    ),
                  ],
                ),
              ),

              // See location button
              TextButton(
                onPressed: controller.seeLocation,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('See location'),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
              ),
            ],
          ),

          Container(
            height: 150,
            decoration: BoxDecoration(
              color: AppTheme.backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: const Center(
              child: Icon(
                Icons.map_outlined,
                size: 48,
                color: Colors.grey,
              ),
            ),
          ),

        ],
      );
    });
  }
}