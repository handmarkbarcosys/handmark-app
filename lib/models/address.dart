import 'package:get/get.dart';

class Address {
  final String id;
  final String type; // e.g., "Home", "Office"
  final String name;
  final String fullAddress;

  Address({
    required this.id,
    required this.type,
    required this.name,
    required this.fullAddress,
  });

  // Helper to create a unique ID (for demonstration)
  static String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'name': name,
      'fullAddress': fullAddress,
    };
  }
}
