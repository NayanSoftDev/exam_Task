import 'package:get/get.dart';
import '../../../../core/models/garage_model/garage_model.dart';

class GarageController extends GetxController {
  final garages = <Garage>[
    Garage(
      id: '1',
      name: 'AI Majid Auto Service',
      rating: 4.8,
      reviews: 127,
      distance: 2.3,
      isOpen: true,
      services: ['AC', 'Engine', 'Brakes'],
      specialization: '',
      imagePath: 'assets/images/img.png', // Add image path
    ),
    Garage(
      id: '2',
      name: 'Emirates Auto Care',
      rating: 4.9,
      reviews: 89,
      distance: 1.8,
      isOpen: true,
      services: ['Luxury', 'German Cars'],
      specialization: 'Luxury • German Cars',
      imagePath: 'assets/images/img.png', // Add image path
    ),
  ].obs;

  final popularServices = [
    {'name': 'AC Repair', 'icon': '❄️'},
    {'name': 'Battery', 'icon': '🔋'},
    {'name': 'Engine', 'icon': '⚙️'},
    {'name': 'Tires', 'icon': '🛞'},
    {'name': 'Electrical', 'icon': '🔌'},
    {'name': 'Spares', 'icon': '🔧'},
  ].obs;
}