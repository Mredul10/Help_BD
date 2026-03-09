// ============================================================
// domain/entities/donor_entity.dart
// Pure domain entity — no framework dependencies
// ============================================================

class DonorEntity {
  final String id;
  final String name;
  final String phone;
  final String bloodGroup;
  final String location;
  final bool isAvailable;
  final DateTime registeredAt;

  const DonorEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.bloodGroup,
    required this.location,
    required this.isAvailable,
    required this.registeredAt,
  });
}
