class Garage {
  final String id;
  final String name;
  final double rating;
  final int reviews;
  final double distance;
  final bool isOpen;
  final List<String> services;
  final String specialization;
  final String? imagePath;
  final bool hasTowing; // New field for towing service

  Garage({
    required this.id,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.distance,
    required this.isOpen,
    required this.services,
    required this.specialization,
    this.imagePath,
    required this.hasTowing,
  });
}