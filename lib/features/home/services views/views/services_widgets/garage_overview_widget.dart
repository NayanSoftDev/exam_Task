import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../services_controller/service_booking_controller.dart';

class GarageOverview extends StatelessWidget {
  final ServiceBookingController controller;

  const GarageOverview({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final garage = controller.garage.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Garage Overview',
            style: AppTheme.headline2.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            garage.description,
            style: AppTheme.bodyText2.copyWith(
              height: 1.5,
            ),
            textAlign: TextAlign.justify,
          ),
        ],
      );
    });
  }
}