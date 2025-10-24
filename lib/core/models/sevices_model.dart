class GarageModel {
  final String id;
  final String name;
  final double rating;
  final int reviews;
  final double distance;
  final List<String> services;
  final String imageUrl;
  final List<String> galleryImages;
  final String description;
  final Map<String, String> operatingHours;
  final String location;

  GarageModel({
    required this.id,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.distance,
    required this.services,
    required this.imageUrl,
    required this.galleryImages,
    required this.description,
    required this.operatingHours,
    required this.location,
  });
}

class ServiceModel {
  final String id;
  final String name;
  final String icon;

  final int duration;

  ServiceModel({
    required this.id,
    required this.name,
    required this.icon,

    required this.duration,
  });
}