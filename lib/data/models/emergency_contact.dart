// ============================================================
// data/models/emergency_contact.dart
// ============================================================

class EmergencyContactModel {
  final String id;
  final String name;
  final String phone;
  final String relation;

  const EmergencyContactModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.relation,
  });

  factory EmergencyContactModel.fromMap(Map<String, dynamic> map) =>
      EmergencyContactModel(
        id: map['id'] ?? '',
        name: map['name'] ?? '',
        phone: map['phone'] ?? '',
        relation: map['relation'] ?? '',
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'phone': phone,
        'relation': relation,
      };

  EmergencyContactModel copyWith({
    String? name,
    String? phone,
    String? relation,
  }) =>
      EmergencyContactModel(
        id: id,
        name: name ?? this.name,
        phone: phone ?? this.phone,
        relation: relation ?? this.relation,
      );
}
