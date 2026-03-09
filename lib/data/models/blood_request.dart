// ============================================================
// data/models/blood_request.dart
// Data-layer model for a blood request
// ============================================================

class BloodRequestModel {
  final String id;
  final String requesterName;
  final String phone;
  final String bloodGroup;
  final int units;
  final String hospital;
  final String location;
  final bool isFulfilled;
  final DateTime requestedAt;

  const BloodRequestModel({
    required this.id,
    required this.requesterName,
    required this.phone,
    required this.bloodGroup,
    required this.units,
    required this.hospital,
    required this.location,
    this.isFulfilled = false,
    required this.requestedAt,
  });

  factory BloodRequestModel.fromMap(Map<String, dynamic> map) =>
      BloodRequestModel(
        id: map['id'] ?? '',
        requesterName: map['requesterName'] ?? '',
        phone: map['phone'] ?? '',
        bloodGroup: map['bloodGroup'] ?? '',
        units: map['units'] ?? 1,
        hospital: map['hospital'] ?? '',
        location: map['location'] ?? '',
        isFulfilled: map['isFulfilled'] ?? false,
        requestedAt:
            DateTime.tryParse(map['requestedAt'] ?? '') ?? DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'requesterName': requesterName,
        'phone': phone,
        'bloodGroup': bloodGroup,
        'units': units,
        'hospital': hospital,
        'location': location,
        'isFulfilled': isFulfilled,
        'requestedAt': requestedAt.toIso8601String(),
      };
}
