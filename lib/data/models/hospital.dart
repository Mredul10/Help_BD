// ============================================================
// data/models/hospital.dart
// Data-layer model for a hospital location
// ============================================================

class HospitalModel {
  final String id;
  final String name;
  final String address;
  final String phone;
  final double lat;
  final double lng;
  final List<String> services;

  const HospitalModel({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.lat,
    required this.lng,
    this.services = const [],
  });

  factory HospitalModel.fromMap(Map<String, dynamic> map) => HospitalModel(
        id: map['id'] ?? '',
        name: map['name'] ?? '',
        address: map['address'] ?? '',
        phone: map['phone'] ?? '',
        lat: (map['lat'] ?? 0.0).toDouble(),
        lng: (map['lng'] ?? 0.0).toDouble(),
        services: List<String>.from(map['services'] ?? []),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'address': address,
        'phone': phone,
        'lat': lat,
        'lng': lng,
        'services': services,
      };
}
