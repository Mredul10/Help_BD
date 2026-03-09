// ============================================================
// data/models/donor.dart
// Data-layer model for a blood donor
// When Firebase is added: map this to/from Firestore documents
// ============================================================

class DonorModel {
  final String id;
  final String name;
  final String phone;
  final String bloodGroup;
  final String location;
  final bool isAvailable;
  final DateTime registeredAt;

  const DonorModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.bloodGroup,
    required this.location,
    this.isAvailable = true,
    required this.registeredAt,
  });

  /// Factory: create from Map (future Firestore use)
  factory DonorModel.fromMap(Map<String, dynamic> map) => DonorModel(
        id: map['id'] ?? '',
        name: map['name'] ?? '',
        phone: map['phone'] ?? '',
        bloodGroup: map['bloodGroup'] ?? '',
        location: map['location'] ?? '',
        isAvailable: map['isAvailable'] ?? true,
        registeredAt: DateTime.tryParse(map['registeredAt'] ?? '') ??
            DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'phone': phone,
        'bloodGroup': bloodGroup,
        'location': location,
        'isAvailable': isAvailable,
        'registeredAt': registeredAt.toIso8601String(),
      };

  DonorModel copyWith({
    String? name,
    String? phone,
    String? bloodGroup,
    String? location,
    bool? isAvailable,
  }) =>
      DonorModel(
        id: id,
        name: name ?? this.name,
        phone: phone ?? this.phone,
        bloodGroup: bloodGroup ?? this.bloodGroup,
        location: location ?? this.location,
        isAvailable: isAvailable ?? this.isAvailable,
        registeredAt: registeredAt,
      );
}
