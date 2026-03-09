// ============================================================
// data/models/ambulance.dart
// Data-layer model for an ambulance entry
// ============================================================

class AmbulanceModel {
  final String id;
  final String driverName;
  final String phone;
  final String vehicleNumber;
  final String area;
  final bool isAvailable;
  final DateTime addedAt;

  const AmbulanceModel({
    required this.id,
    required this.driverName,
    required this.phone,
    required this.vehicleNumber,
    required this.area,
    this.isAvailable = true,
    required this.addedAt,
  });

  factory AmbulanceModel.fromMap(Map<String, dynamic> map) => AmbulanceModel(
        id: map['id'] ?? '',
        driverName: map['driverName'] ?? '',
        phone: map['phone'] ?? '',
        vehicleNumber: map['vehicleNumber'] ?? '',
        area: map['area'] ?? '',
        isAvailable: map['isAvailable'] ?? true,
        addedAt: DateTime.tryParse(map['addedAt'] ?? '') ?? DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'driverName': driverName,
        'phone': phone,
        'vehicleNumber': vehicleNumber,
        'area': area,
        'isAvailable': isAvailable,
        'addedAt': addedAt.toIso8601String(),
      };
}
