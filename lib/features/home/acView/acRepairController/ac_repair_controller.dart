import 'package:get/get.dart';
import '../../../../core/models/acModel/aac_model.dart';

class ACRepairController extends GetxController {
  final garages = <Garage>[
    Garage(
      id: '1',
      name: 'Al Majid Auto Service',
      rating: 4.8,
      reviews: 127,
      distance: 0.3,
      isOpen: true,
      services: ['AC', 'Engine', 'Brakes'],
      specialization: '',
      hasTowing: true,
        imagePath: "assets/images/servicebooking.png"

    ),
    Garage(
      id: '2',
      name: 'Emirates Auto Care',
      rating: 4.9,
      reviews: 89,
      distance: 0.8,
      isOpen: true,
      services: ['Luxury', 'German Cars'],
      specialization: 'Luxury • German Cars',
      hasTowing: false,
        imagePath: "assets/images/servicebooking3.png"
    ),
    Garage(
      id: '3',
      name: 'Al Futtaim Auto Center',
      rating: 4.9,
      reviews: 89,
      distance: 1.8,
      isOpen: true,
      services: ['AC', 'Engine', 'Brakes'],
      specialization: '',
      hasTowing: true,
        imagePath: "assets/images/servicebooking4.png"

    ),
    Garage(
      id: '4',
      name: 'Al Khaleej Auto Center',
      rating: 4.9,
      reviews: 89,
      distance: 1.8,
      isOpen: true,
      services: ['Luxury', 'German Cars'],
      specialization: 'Luxury • German Cars',
      hasTowing: false,
        imagePath: "assets/images/servicesbooking2.png"
    ),
    Garage(
      id: '5',
      name: 'Emirates Motor Works',
      rating: 4.9,
      reviews: 89,
      distance: 2.8,
      isOpen: true,
      services: ['AC', 'Engine', 'Brakes'],
      specialization: '',
      hasTowing: true,
      imagePath: "assets/images/servicesbooking5.png"
    ),
  ].obs;

  var searchQuery = ''.obs;

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }
}