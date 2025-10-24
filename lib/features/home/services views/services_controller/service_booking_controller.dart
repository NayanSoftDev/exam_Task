import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/models/garage_model/garage_model.dart';
import '../../../../core/models/sevices_model.dart';
import '../../callConfireVIew/widgets/confirm_call_dialog.dart';
import '../../customerSupportView/view/help_support_view.dart';

class ServiceBookingController extends GetxController {

  final String garagePhone = '+971-XXX-XXXX';

  late Garage selectedGarage;

  @override
  void onInit() {
    super.onInit();
    // Get the garage data passed from home screen
    selectedGarage = Get.arguments as Garage;
  }

  final garage = GarageModel(
    id: '1',
    name: 'Al Majid Auto Service',
    rating: 4.8,
    reviews: 127,
    distance: 0.3,
    services: ['Towing', 'AC', 'Engine', 'Brakes'],
    imageUrl: 'assets/images/servicebooking.png', // Cover image
    galleryImages: [ // Horizontal gallery images
      'assets/images/servicebooking3.png',
      'assets/images/servicebooking4.png',
      'assets/images/servicesbooking2.png',
      'assets/images/servicesbooking5.png',
      'assets/images/servicesbooking2.png',
    ],
    description: 'Established in 2015, Al Noor Auto Garage is a certified multi-brand car service provider in Dubai. Our expert mechanics handle everything from diagnostics to full repairs using advanced equipment and genuine parts.',
    operatingHours: {
      'Sat – Thu': '8:00 AM – 8:00 PM',
      'Friday': 'Closed',
    },
    location: 'Al Ousais Industrial Area 2, Dubai, UAE',
  ).obs;

  void seeLocation() {
    Get.snackbar('Location', 'Opening location...');
  }

  void viewImage(int index) {
    Get.dialog(
      Dialog(
        child: Image.asset(
          garage.value.galleryImages[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[200],
              child: const Icon(
                Icons.photo,
                color: Colors.grey,
                size: 50,
              ),
            );
          },
        ),
      ),
    );
  }

  void showCallConfirmation() {
    Get.dialog(
      ConfirmCallDialog(
        garageName: selectedGarage.name,
        garagePhone: garagePhone,
      ),
      barrierDismissible: false,
    );
  }

  void openChat() {
    Get.to(() => HelpSupportView());
  }

  final servicesList = <ServiceModel>[
    ServiceModel(
      id: '1',
      name: 'AC Service',
      icon: '❄️',
      duration: 60,
    ),
    ServiceModel(
      id: '2',
      name: 'Battery Replacement',
      icon: '🔋',
      duration: 30,
    ),
    ServiceModel(
      id: '3',
      name: 'Engine Diagnostics',
      icon: '🔧',
      duration: 45,
    ),
    ServiceModel(
      id: '4',
      name: 'Electrical',
      icon: '⚡',
      duration: 90,
    ),
    ServiceModel(
      id: '5',
      name: 'Tires',
      icon: '🛞',
      duration: 120,
    ),
    ServiceModel(
      id: '6',
      name: 'Spares',
      icon: '🛠️',
      duration: 0,
    ),
  ].obs;

  final selectedServices = <String>[].obs;
  var currentIndex = 0.obs;

  void toggleService(String serviceId) {
    if (selectedServices.contains(serviceId)) {
      selectedServices.remove(serviceId);
    } else {
      selectedServices.add(serviceId);
    }
  }

  bool isServiceSelected(String serviceId) {
    return selectedServices.contains(serviceId);
  }

  void writeReview() {
    Get.snackbar(
      'Write Review',
      'Review feature coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void bookService() {
    if (selectedServices.isEmpty) {
      Get.snackbar(
        'No Service Selected',
        'Please select at least one service to book',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.snackbar(
      'Booking Confirmed',
      'Your service booking has been confirmed!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Navigation methods for bottom nav
  void navigateToSpareParts() {
    Get.offAllNamed('/spare-parts');
  }

  void navigateToHome() {
    Get.offAllNamed('/');
  }

  void navigateToSupport() {
    Get.offAllNamed('/help-support');
  }

  void navigateToProfile() {
    Get.offAllNamed('/profile');
  }
}