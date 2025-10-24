import 'package:get/get.dart';

class Category {
  final String name;
  final String icon;

  Category({required this.name, required this.icon});
}

class SparePart {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String imageUrl;

  SparePart({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
  });
}

class SparePartsController extends GetxController {
  var selectedModel = 'Select model'.obs;
  var selectedCategory = 'Category...'.obs;
  var searchQuery = ''.obs;

  final categories = <Category>[
    Category(name: 'Engine', icon: '🚗'),
    Category(name: 'Body', icon: '🔧'),
    Category(name: 'Brakes', icon: '🛑'),
    Category(name: 'Electric', icon: '⚡'),
    Category(name: 'Fluids', icon: '🛢️'),
    Category(name: 'Tools', icon: '🛠️'),
    Category(name: 'Safety', icon: '🛡️'),
    Category(name: 'More', icon: '➕'),
  ].obs;

  final allParts = <SparePart>[
    SparePart(
      id: '1',
      name: 'Brake Pads',
      description: 'Premium Quality',
      price: 89.99,
      rating: 4.8,
      imageUrl: 'assets/images/servicesbooking5.png',
    ),
    SparePart(
      id: '2',
      name: 'Oil Filter',
      description: 'OEM Standard',
      price: 24.99,
      rating: 4.9,
      imageUrl: 'assets/images/servicesbooking2.png',
    ),
    SparePart(
      id: '3',
      name: 'LE Su',
      description: 'Premium Quality',
      price: 1.00,
      rating: 4.7,
      imageUrl: 'assets/images/servicebooking.png',
    ),
  ].obs;

  final todaysDeals = <SparePart>[
    SparePart(
      id: '1',
      name: 'Brake Pads',
      description: 'Premium Quality',
      price: 89.99,
      rating: 4.8,
      imageUrl: 'assets/images/servicebooking3.png',
    ),
    SparePart(
      id: '2',
      name: 'Oil Filter',
      description: 'OEM Standard',
      price: 24.99,
      rating: 4.9,
      imageUrl: 'assets/images/img (1).png',
    ),
    SparePart(
      id: '3',
      name: 'LE Su',
      description: 'Premium Quality',
      price: 1.00,
      rating: 4.7,
      imageUrl: 'assets/images/servicesbooking2.png',
    ),
  ].obs;

  void updateModel(String model) {
    selectedModel.value = model;
  }

  void updateCategory(String category) {
    selectedCategory.value = category;
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void sellNow() {
    print('Navigate to sell parts screen');
    // Get.to(() => SellPartsView());
  }

  void viewAllParts() {
    print('Navigate to all parts screen');
    // Get.to(() => AllPartsView());
  }

  void viewAllDeals() {
    print('Navigate to all deals screen');
    // Get.to(() => AllDealsView());
  }
}