import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../services_controller/service_booking_controller.dart';

class OperatingHours extends StatelessWidget {
  final ServiceBookingController controller;

  const OperatingHours({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final operatingHours = controller.garage.value.operatingHours;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Operating Hours',
            style: AppTheme.headline2.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.white,

            ),
            child: Column(
              children: operatingHours.entries.map((entry) {
                final isOpen = entry.value != 'Closed';
                final statusText = isOpen ? 'Open' : 'Closed';
                final statusColor = isOpen ? Colors.green : Colors.red;

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Day and Time together
                      Expanded(
                        child: Row(
                          children: [
                            Text(
                              entry.key,
                              style: AppTheme.bodyText1.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              isOpen ? entry.value : '',
                              style: AppTheme.bodyText2.copyWith(
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Open/Closed Status (text only)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          statusText,
                          style: AppTheme.bodyText2.copyWith(
                            color: statusColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      );
    });
  }
}